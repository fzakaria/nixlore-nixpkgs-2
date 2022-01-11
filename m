From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/jupyterhub: improve the module
Date: Tue, 11 Jan 2022 16:28:58 +0000
Message-ID: <154598.patch.304d1c12a277@nixpkgs.nixlore.dev>
In-Reply-To: <154598@nixpkgs.nixlore.dev>
References: <154598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154598/commits/304d1c12a2774b553f611e5a86ebeff956ef0f95
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aim of these improvements is to make JupyterHub more secure, support
more spawners (including Docker) and make it more smart for common use
cases.

* Change the default spawner from SystemdSpawner to SudoSpawner. This
allows us to run jupyterhub as non-root user, which should greatly
improve overall security. The only binary that is run with elevated user
privileges is `sudospawner`, which (hopefully) only allows limited
number of operations, such as spawning kernels for different users.
SystemdSpawner is still supported and can be chosen using the
configuration option. In this case jupyterhub is run as root user. No
user data migration is needed, only the method itself of spawning
singleuser notebooks is different.

* Add support for DockerSpawner, using as foundation excellent work
found here:

https://github.com/acelpb/acelpb/blob/e538241d6f1ec81b63274f3dd14448ea599c8cb3/modules/jupyterhub.nix

Extra features include hub IP address detection, creation of home and shared
data directories and periodic cleanup of images so that they are kept up
to date.

* Automatically include needed Python packages and configuration for
some spawners and authentication modules. To make that possible we
deprecate `jupyter{lab,hub}Env` options in favor of more composable
`jupyter{lab,hub}ExtraPackages`.

* Drop `stateDirectory` option as possible gains from it (IMO) don't
justify increased module complexity.

* Small style changes.
---
 .../from_md/release-notes/rl-2205.section.xml |  21 ++
 .../manual/release-notes/rl-2205.section.md   |   2 +
 .../development/jupyterhub/default.nix        | 280 +++++++++++++-----
 3 files changed, 236 insertions(+), 67 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index a020a52cf7cd..41f48aaef290 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -277,6 +277,27 @@
           follow with upstream changes.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          JupyterHub module (<literal>services.jupyterhub</literal>) has
+          been reworked to run the service as a non-root user. Default
+          spawner has been changed to <literal>SudoSpawner</literal>,
+          which shouldn’t break existing setups and user data but spawns
+          notebooks in a different way. <literal>jupyterhubEnv</literal>
+          and <literal>jupyterlabEnv</literal> have been removed in
+          favor of <literal>jupyterhubExtraPackages</literal> and
+          <literal>jupyterlabExtraPackages</literal>, which allow more
+          composability. The module now adds some packages to these
+          lists automatically depending on which spawners and
+          authenticators are used. We now also support
+          <literal>DockerSpawner</literal>, which doesn’t allow
+          declarative kernels but may be favored for cases when using
+          standard images and Conda packages is preferred. Finally,
+          <literal>stateDirectory</literal> option has been removed and
+          we now always use <literal>/var/lib/jupyterhub</literal> as
+          the state directory.
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
   <section xml:id="sec-release-22.05-notable-changes">
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 768766ad249f..b77b6d852b26 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -89,6 +89,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - `services.thelounge.private` was removed in favor of `services.thelounge.public`, to follow with upstream changes.
 
+- JupyterHub module (`services.jupyterhub`) has been reworked to run the service as a non-root user. Default spawner has been changed to `SudoSpawner`, which shouldn't break existing setups and user data but spawns notebooks in a different way. `jupyterhubEnv` and `jupyterlabEnv` have been removed in favor of `jupyterhubExtraPackages` and `jupyterlabExtraPackages`, which allow more composability. The module now adds some packages to these lists automatically depending on which spawners and authenticators are used. We now also support `DockerSpawner`, which doesn't allow declarative kernels but may be favored for cases when using standard images and Conda packages is preferred. Finally, `stateDirectory` option has been removed and we now always use `/var/lib/jupyterhub` as the state directory.
+
 ## Other Notable Changes {#sec-release-22.05-notable-changes}
 
 - The option [services.redis.servers](#opt-services.redis.servers) was added
diff --git a/nixos/modules/services/development/jupyterhub/default.nix b/nixos/modules/services/development/jupyterhub/default.nix
index fa6b3be960ab..6dac0d91a57d 100644
--- a/nixos/modules/services/development/jupyterhub/default.nix
+++ b/nixos/modules/services/development/jupyterhub/default.nix
@@ -6,51 +6,166 @@ let
 
   cfg = config.services.jupyterhub;
 
-  kernels = (pkgs.jupyter-kernel.create  {
+  # https://github.com/jupyterhub/systemdspawner#root-access
+  runAsRoot = cfg.spawner == "systemdspawner.SystemdSpawner";
+  localProcess = elem cfg.spawner ["systemdspawner.SystemdSpawner" "sudospawner.SudoSpawner"];
+
+  kernels = (pkgs.jupyter-kernel.create {
     definitions = if cfg.kernels != null
       then cfg.kernels
       else  pkgs.jupyter-kernel.default;
   });
 
+  jupyterhubEnv = pkgs.python3.withPackages (p: [
+    p.jupyterhub
+  ] ++ optional (cfg.spawner == "sudospawner.SudoSpawner") p.sudospawner
+    ++ optional (cfg.spawner == "systemdspawner.SystemdSpawner") p.jupyterhub-systemdspawner
+    ++ optional (cfg.spawner == "dockerspawner.DockerSpawner") p.dockerspawner
+    ++ optional (hasPrefix "oauthenticator." cfg.authentication) p.oauthenticator
+    ++ cfg.jupyterhubExtraPackages p);
+
+  sudospawnerCmd = pkgs.stdenv.mkDerivation {
+    name = "sudospawner-with-runner";
+
+    nativeBuildInputs = [ pkgs.python3.pkgs.wrapPython ];
+    pythonPath = [ pkgs.python3.pkgs.sudospawner ];
+
+    buildCommand = ''
+      mkdir -p $out/bin
+
+      cat >$out/bin/jupyterhub-singleuser <<EOF
+      #!${pkgs.stdenv.shell}
+      export JUPYTER_PATH="${kernels}"
+      exec ${jupyterlabEnv}/bin/jupyterhub-singleuser "\$@"
+      EOF
+      chmod +x $out/bin/jupyterhub-singleuser
+
+      # sudospawner executes `jupyterhub-singleruser` binary from its directory.
+      # Make an executable here so that it calls our script.
+      cat >$out/bin/sudospawner <<EOF
+      #!${pkgs.python3.interpreter}
+      from sudospawner import mediator
+      mediator.main()
+      EOF
+      chmod +x $out/bin/sudospawner
+
+      wrapPythonProgramsIn $out/bin "$pythonPath"
+    '';
+  };
+
+  jupyterlabEnv = pkgs.python3.withPackages (p: [
+    p.jupyterhub
+    p.jupyterlab
+  ] ++ cfg.jupyterlabExtraPackages p);
+
   jupyterhubConfig = pkgs.writeText "jupyterhub_config.py" ''
     c.JupyterHub.bind_url = "http://${cfg.host}:${toString cfg.port}"
 
     c.JupyterHub.authenticator_class = "${cfg.authentication}"
     c.JupyterHub.spawner_class = "${cfg.spawner}"
 
-    c.SystemdSpawner.default_url = '/lab'
-    c.SystemdSpawner.cmd = "${cfg.jupyterlabEnv}/bin/jupyterhub-singleuser"
-    c.SystemdSpawner.environment = {
-      'JUPYTER_PATH': '${kernels}'
-    }
+    c.Spawner.default_url = '/lab'
+
+    ${optionalString (cfg.spawner == "sudospawner.SudoSpawner") ''
+      c.SudoSpawner.sudospawner_path = "${sudospawnerCmd}/bin/sudospawner";
+    ''}
+    ${optionalString (cfg.spawner == "systemdspawner.SystemdSpawner") ''
+      c.SystemdSpawner.cmd = "${jupyterlabEnv}/bin/jupyterhub-singleuser"
+      c.SystemdSpawner.environment = {
+        'JUPYTER_PATH': '${kernels}'
+      }
+    ''}
+    ${optionalString (cfg.spawner == "dockerspawner.DockerSpawner") ''
+      import socket
+      import fcntl
+      import struct
+      from pathlib import Path
+
+      # Make JupyterHub accessible from Docker containers.
+      def get_ip_address(ifname):
+          s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
+          try:
+              return socket.inet_ntoa(fcntl.ioctl(
+                  s.fileno(),
+                  0x8915, # SIOCGIFADDR
+                  struct.pack(b'256s', ifname[:15].encode('ascii'))
+              )[20:24])
+          finally:
+              s.close()
+
+      c.JupyterHub.hub_ip = get_ip_address('docker0')
+
+      # Create user home directory.
+      def create_dir_hook(spawner):
+          user_home = Path('/var/lib/jupyterhub/user_data/') / spawner.escaped_name
+          if not user_home.exists():
+              user_home.mkdir()
+              shared_data = user_home / 'shared_data'
+              if not shared_data.exists():
+                shared_data.mkdir()
+
+      c.DockerSpawner.pre_spawn_hook = create_dir_hook
+
+      c.DockerSpawner.volumes = {
+        '/var/lib/jupyterhub/user_data/{username}': '/home/jovyan',
+        '/var/lib/jupyterhub/shared_envs': '/opt/conda/envs',
+        '/var/lib/jupyterhub/shared_config': '/usr/local/share/jupyter',
+        '/var/lib/jupyterhub/shared_data': '/home/jovyan/shared_data',
+      }
+    ''}
 
     ${cfg.extraConfig}
   '';
+
+  preStart = pkgs.writeScript "docker-pre-start" ''
+    #!${pkgs.stdenv.shell}
+
+    ${optionalString (cfg.spawner == "dockerspawner.DockerSpawner") ''
+      # Remove old images (so they are updated).
+      docker rm $(docker ps --filter status=exited --filter name=jupyter -q) || true
+
+      # Mounted directories need to have sticky group permission compatible with docker image users (uid 100).
+      install -d -o jupyterhub -g jupyterhub -m 775 /var/lib/jupyterhub/{user_data,shared_envs,shared_config,shared_data}
+      setfacl -d -m g:100:rwx /var/lib/jupyterhub/{user_data,shared_envs,shared_config,shared_data}
+      setfacl -m g:100:rwx /var/lib/jupyterhub/{user_data,shared_envs,shared_config,shared_data}
+    ''}
+  '';
+
 in {
   meta.maintainers = with maintainers; [ costrouc ];
 
   options.services.jupyterhub = {
-    enable = mkEnableOption "Jupyterhub development server";
+    enable = mkEnableOption "JupyterHub development server";
 
     authentication = mkOption {
       type = types.str;
       default = "jupyterhub.auth.PAMAuthenticator";
       description = ''
-        Jupyterhub authentication to use
+        JupyterHub authentication to use.
 
         There are many authenticators available including: oauth, pam,
         ldap, kerberos, etc.
+
+        We support <literal>jupyterhub.auth.PAMAuthenticator</literal> and
+        authenticators provided by <literal>oauthenticator</literal> package.
+        Other authenticators require adding necessary packages and possibly
+        extra configuration.
       '';
     };
 
     spawner = mkOption {
       type = types.str;
-      default = "systemdspawner.SystemdSpawner";
+      default = "sudospawner.SudoSpawner";
       description = ''
-        Jupyterhub spawner to use
+        JupyterHub spawner to use.
 
         There are many spawners available including: local process,
-        systemd, docker, kubernetes, yarn, batch, etc.
+        sudo, systemd, docker, kubernetes, yarn, batch, etc.
+
+        We support <literal>sudospawner</literal>,
+        <literal>systemdspawner</literal> and <literal>dockerspawner</literal>
+        spawners. Other spawners require adding necessary packages and possibly
+        extra configuration.
       '';
     };
 
@@ -58,13 +173,13 @@ in {
       type = types.lines;
       default = "";
       description = ''
-        Extra contents appended to the jupyterhub configuration
+        Extra contents appended to the JupyterHub configuration.
 
-        Jupyterhub configuration is a normal python file using
-        Traitlets. https://jupyterhub.readthedocs.io/en/stable/getting-started/config-basics.html. The
-        base configuration of this module was designed to have sane
-        defaults for configuration but you can override anything since
-        this is a python file.
+        JupyterHub configuration is a normal python file using
+        <link xlink:href="https://jupyterhub.readthedocs.io/en/stable/getting-started/config-basics.html">Traitlets</link>.
+        The base configuration of this module was designed to have sane
+        defaults for configuration but you can override anything since this is
+        a Python file.
       '';
       example = ''
         c.SystemdSpawner.mem_limit = '8G'
@@ -72,20 +187,18 @@ in {
       '';
     };
 
-    jupyterhubEnv = mkOption {
-      type = types.package;
-      default = pkgs.python3.withPackages (p: with p; [
-        jupyterhub
+    jupyterhubExtraPackages = mkOption {
+      type = types.functionTo (types.listOf types.package);
+      default = p: with p; [
         jupyterhub-systemdspawner
-      ]);
+      ];
       defaultText = literalExpression ''
-        pkgs.python3.withPackages (p: with p; [
-          jupyterhub
+        p: with p; [
           jupyterhub-systemdspawner
-        ])
+        ]
       '';
       description = ''
-        Python environment to run jupyterhub
+        Extra Python packages in JupyterHub environment.
 
         Customizing will affect the packages available in the hub and
         proxy. This will allow packages to be available for the
@@ -94,26 +207,21 @@ in {
       '';
     };
 
-    jupyterlabEnv = mkOption {
-      type = types.package;
-      default = pkgs.python3.withPackages (p: with p; [
-        jupyterhub
-        jupyterlab
-      ]);
-      defaultText = literalExpression ''
-        pkgs.python3.withPackages (p: with p; [
-          jupyterhub
-          jupyterlab
-        ])
-      '';
+    jupyterlabExtraPackages = mkOption {
+      type = types.functionTo (types.listOf types.package);
+      default = p: [];
+      defaultText = literalExpression "p: with p; []";
       description = ''
-        Python environment to run jupyterlab
+        Extra Python packages in JupyterLab environment.
 
         Customizing will affect the packages available in the
-        jupyterlab server and the default kernel provided. This is the
+        JupyterLab server and the default kernel provided. This is the
         way to customize the jupyterlab extensions and jupyter
         notebook extensions. This will not normally need to
         be changed.
+
+        This has no effect if a non-local process spawner is used, such as
+        Docker spawner.
       '';
     };
 
@@ -147,12 +255,14 @@ in {
         }
       '';
       description = ''
-        Declarative kernel config
+        Declarative kernel configuration.
 
         Kernels can be declared in any language that supports and has
         the required dependencies to communicate with a jupyter server.
         In python's case, it means that ipykernel package must always be
         included in the list of packages of the targeted environment.
+
+        This has no effect if a non-default spawner is used.
       '';
     };
 
@@ -160,7 +270,7 @@ in {
       type = types.port;
       default = 8000;
       description = ''
-        Port number Jupyterhub will be listening on
+        Port number JupyterHub will be listening on.
       '';
     };
 
@@ -168,35 +278,71 @@ in {
       type = types.str;
       default = "0.0.0.0";
       description = ''
-        Bind IP JupyterHub will be listening on
+        Bind IP JupyterHub will be listening on.
       '';
     };
+  };
 
-    stateDirectory = mkOption {
-      type = types.str;
-      default = "jupyterhub";
-      description = ''
-        Directory for jupyterhub state (token + database)
+  imports = [
+    (mkRemovedOptionModule [ "services" "jupyterhub" "jupyterhubEnv" ] ''
+      Please use `services.jupyterhub.jupyterhubExtraPackages` instead!
+    '')
+    (mkRemovedOptionModule [ "services" "jupyterhub" "jupyterlabEnv" ] ''
+      Please use `services.jupyterhub.jupyterlabExtraPackages` instead!
+    '')
+    (mkRemovedOptionModule [ "services" "jupyterhub" "stateDirectory" ] ''
+      `/var/lib/jupyterlab` is always used as the state directory now.
+    '')
+  ];
+
+  config = mkIf cfg.enable {
+    systemd.services.jupyterhub = {
+      description = "JupyterHub development server";
+
+      after = [ "network.target" ] ++ optional (cfg.spawner == "dockerspawner.DockerSpawner") "docker.service";
+      wantedBy = [ "multi-user.target" ];
+
+      path =
+        optional (cfg.spawner == "sudospawner.SudoSpawner") "/run/wrappers"
+        ++ optionals (cfg.spawner == "dockerspawner.DockerSpawner") [
+          pkgs.acl
+          pkgs.docker
+        ];
+
+      serviceConfig = {
+        Restart = "always";
+        ExecStart = "${jupyterhubEnv}/bin/jupyterhub --config ${jupyterhubConfig}";
+        ExecStartPre = "+${preStart}";
+        User = mkIf (!runAsRoot) "jupyterhub";
+        Group = mkIf (!runAsRoot) "jupyterhub";
+        StateDirectory = "jupyterhub";
+        WorkingDirectory = "/var/lib/jupyterhub";
+      };
+    };
+
+    security.sudo = mkIf (cfg.spawner == "sudospawner.SudoSpawner") {
+      enable = true;
+      extraConfig = ''
+        Cmnd_Alias JUPYTER_CMD = ${sudospawnerCmd}/bin/sudospawner
+        jupyterhub ALL=(%users) NOPASSWD:JUPYTER_CMD
       '';
     };
-  };
 
-  config = mkMerge [
-    (mkIf cfg.enable  {
-      systemd.services.jupyterhub = {
-        description = "Jupyterhub development server";
-
-        after = [ "network.target" ];
-        wantedBy = [ "multi-user.target" ];
-
-        serviceConfig = {
-          Restart = "always";
-          ExecStart = "${cfg.jupyterhubEnv}/bin/jupyterhub --config ${jupyterhubConfig}";
-          User = "root";
-          StateDirectory = cfg.stateDirectory;
-          WorkingDirectory = "/var/lib/${cfg.stateDirectory}";
-        };
-      };
-    })
-  ];
+    virtualisation.docker = mkIf (cfg.spawner == "dockerspawner.DockerSpawner") {
+      enable = true;
+      # Needed to get interface IP address.
+      enableOnBoot = true;
+    };
+
+    users.users.jupyterhub = mkIf (!runAsRoot) {
+      extraGroups =
+        optional (cfg.authentication == "jupyterhub.auth.PAMAuthenticator") "shadow"
+        ++ optional (cfg.spawner == "dockerspawner.DockerSpawner") "docker";
+      group = "jupyterhub";
+      home = "/var/lib/jupyterhub";
+      isSystemUser = true;
+    };
+
+    users.groups.jupyterhub = mkIf (!runAsRoot) {};
+  };
 }
