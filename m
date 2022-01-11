From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] WIP
Date: Tue, 11 Jan 2022 17:23:56 +0000
Message-ID: <154610.patch.27caadc59973@nixpkgs.nixlore.dev>
In-Reply-To: <154610@nixpkgs.nixlore.dev>
References: <154610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154610/commits/27caadc59973a088b43c127fd8d633206bf4e6e0
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/kresd.nix | 101 ++++++++++++++++----
 pkgs/servers/dns/knot-resolver/default.nix  |  47 +++++----
 pkgs/servers/dns/knot-resolver/manager.nix  |  44 +++++++++
 pkgs/top-level/all-packages.nix             |   1 +
 4 files changed, 153 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/servers/dns/knot-resolver/manager.nix

diff --git a/nixos/modules/services/networking/kresd.nix b/nixos/modules/services/networking/kresd.nix
index 892f863aacfe..5366ae4a46cc 100644
--- a/nixos/modules/services/networking/kresd.nix
+++ b/nixos/modules/services/networking/kresd.nix
@@ -2,6 +2,13 @@
 let
   cfg = config.services.kresd;
 
+  # TODO: partial override of defaults doesn't work,
+  # but perhaps it will be OK as empty anyway?
+  settings_default = { };
+
+  withManager = true;
+  manager = pkgs.knot-resolver-manager;
+
   # Convert systemd-style address specification to kresd config line(s).
   # On Nix level we don't attempt to precisely validate the address specifications.
   # The optional IPv6 scope spec comes *after* port, perhaps surprisingly.
@@ -20,13 +27,31 @@ let
         net.listen(${addrSpec}, ${port}, { kind = '${kind}', freebind = true })
       '';
 
-  configFile = pkgs.writeText "kresd.conf" (
-    ""
-    + lib.concatMapStrings (mkListen "dns") cfg.listenPlain
-    + lib.concatMapStrings (mkListen "tls") cfg.listenTLS
-    + lib.concatMapStrings (mkListen "doh2") cfg.listenDoH
-    + cfg.extraConfig
-  );
+    json-oneline = pkgs.writeTextFile {
+      name = "kresd-oneline.json";
+      text = builtins.toJSON cfg.settings;
+    };
+    # - use jq to get a pretty JSON
+    # - then validate it, so that most errors get found during OS build (not activation)
+    json = pkgs.runCommandLocal "kresd.json" {} ''
+      '${pkgs.jq}/bin/jq' < '${json-oneline}' > "$out"
+      '${manager}/bin/kresctl' validate --no-strict "$out"
+    '';
+    #*/
+
+  configFile = if cfg.settings == settings_default
+    then pkgs.writeText "kresd.lua" (
+      ""
+      + lib.concatMapStrings (mkListen "dns") cfg.listenPlain
+      + lib.concatMapStrings (mkListen "tls") cfg.listenTLS
+      + lib.concatMapStrings (mkListen "doh2") cfg.listenDoH
+      + cfg.extraConfig
+    )
+    else let
+      checks = cfg.extraConfig == ""; # FIXME: cfg.instances + cfg.listen*
+      in assert checks; pkgs.runCommandLocal "kresd.lua" {} ''
+        ${manager}/bin/kresctl convert --no-strict '${json}' "$out"
+      '';
 in {
   meta.maintainers = [ lib.maintainers.vcunat /* upstream developer */ ];
 
@@ -57,6 +82,22 @@ in {
     package = lib.mkPackageOption pkgs "knot-resolver" {
       example = "knot-resolver.override { extraFeatures = true; }";
     };
+    settings = lib.mkOption { # see RFC 42
+      type = lib.types.submodule { # TODO: avoid regeneration of docs on config changes
+        freeformType = (pkgs.formats.yaml {}).type;
+      };
+      default = settings_default;
+      description = ''
+        Highly experimental!!!
+        Nix-based (RFC 42) configuration for Knot Resolver.
+
+        FIXME many issues, e.g.:
+         - old listen{Plain,TLS,DoH} config gets silently ignored
+
+        <link xlink:href="https://example.com/docs/foo"/>
+        for supported values.
+      '';
+    };
     extraConfig = lib.mkOption {
       type = lib.types.lines;
       default = "";
@@ -100,12 +141,13 @@ in {
         You can dynamically start/stop them at will, so this is just system default.
       '';
     };
-    # TODO: perhaps options for more common stuff like cache size or forwarding
+    # TODO: option to create tmpfs for cache?  (It's bad for disk on a busy resolver.)
   };
 
   ###### implementation
   config = lib.mkIf cfg.enable {
-    environment.etc."knot-resolver/kresd.conf".source = configFile; # not required
+    environment.etc."knot-resolver/kresd.lua".source = configFile; # not required
+    environment.etc."knot-resolver/kresd.json".source = json; # not required
 
     networking.resolvconf.useLocalResolver = lib.mkDefault true;
 
@@ -116,16 +158,25 @@ in {
       };
     users.groups.knot-resolver.gid = null;
 
-    systemd.packages = [ cfg.package ]; # the units are patched inside the package a bit
+    #FIXME: ?conditionalize, reuse upstream unit & clean up, etc.
+    systemd.services.knot-resolver.wantedBy = [ "multi-user.target" ]; # TODO: more
+    systemd.services.knot-resolver.path = [ (lib.getBin cfg.package) ];
+    systemd.services.knot-resolver.serviceConfig = {
+      ExecStart = "${manager}/bin/knot-resolver --config=${json}";
+      Environment = "KRES_LOGGING_TARGET=syslog";
+      # Actually, it's unclear whether reloading will really be useful,
+      # but why not fix it anyway.  (We'd need to recognize config-only changes.)
+      ExecReload = "${manager}/bin/kresctl reload --config=${json}";
+
+      Type = "notify";
+      TimeoutStartSec = "10s";
+      KillSignal = "SIGINT";
+      WorkingDirectory = "/run/knot-resolver";
+      User = "knot-resolver";
+      Group = "knot-resolver";
+      CapabilityBoundingSet = "CAP_NET_BIND_SERVICE CAP_SETPCAP";
+      AmbientCapabilities   = "CAP_NET_BIND_SERVICE CAP_SETPCAP";
 
-    systemd.targets.kresd = { # configure units started by default
-      wantedBy = [ "multi-user.target" ];
-      wants = [ "kres-cache-gc.service" ]
-        ++ map (i: "kresd@${toString i}.service") (lib.range 1 cfg.instances);
-    };
-    systemd.services."kresd@".serviceConfig = {
-      ExecStart = "${cfg.package}/bin/kresd --noninteractive "
-        + "-c ${cfg.package}/lib/knot-resolver/distro-preconfig.lua -c ${configFile}";
       # Ensure /run/knot-resolver exists
       RuntimeDirectory = "knot-resolver";
       RuntimeDirectoryMode = "0770";
@@ -137,6 +188,18 @@ in {
       CacheDirectoryMode = "0770";
     };
     # We don't mind running stop phase from wrong version.  It seems less racy.
-    systemd.services."kresd@".stopIfChanged = false;
+    systemd.services.knot-resolver.stopIfChanged = false;
+
+
+    # TODO: also install shell completions, maybe man pages, etc.
+    environment.systemPackages = [
+      (pkgs.runCommandLocal "knot-resolver-cmds"
+        { nativeBuildInputs = [ pkgs.makeWrapper ]; }
+        # Wrapping, as config might've changed the location of the management socket.
+        ''
+          makeWrapper '${manager}/bin/kresctl' "$out/bin/kresctl" \
+            --add-flags --config=${json}
+        '')
+    ];
   };
 }
diff --git a/pkgs/servers/dns/knot-resolver/default.nix b/pkgs/servers/dns/knot-resolver/default.nix
index 198c7835fd8b..f73d0823d240 100644
--- a/pkgs/servers/dns/knot-resolver/default.nix
+++ b/pkgs/servers/dns/knot-resolver/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl
+{ lib, stdenv, fetchFromGitLab, fetchpatch
 # native deps.
 , runCommand, pkg-config, meson, ninja, makeWrapper
 # build+runtime deps.
@@ -17,36 +17,39 @@ inherit (lib) optional optionals optionalString;
 lua = luajitPackages;
 
 unwrapped = stdenv.mkDerivation rec {
-  pname = "knot-resolver";
-  version = "5.7.4";
-
-  src = fetchurl {
-    url = "https://secure.nic.cz/files/knot-resolver/${pname}-${version}.tar.xz";
-    hash = "sha256-a22m7PBoKAQa+tRN+iJ3gfCuNK0YOmZwCFCTVdGL2cg=";
+  pname = "knot-resolver-core";
+  version = "6.0.8-" + src.rev;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.nic.cz";
+    owner = "knot";
+    repo = "knot-resolver";
+    fetchSubmodules = true; # yes, unfortunately hard to work around
+    #rev = "7ef1a7ce0d4"; hash = "sha256-uWoXBgZV42DoBLTZ27gAuIXw7c6iJlAYsOsGhu0Gz+Y=";
+    rev = "b8ec0127"; hash = "sha256-16xFNMsSg+6cZLhtk9BlW5skwP7IDKrFEYZNpoxbJMY="; # !1613 @ 2024-09-24
   };
+  patches = [
+    (fetchpatch {
+      name = "local-data-dname.patch";
+      url = "https://gitlab.nic.cz/knot/knot-resolver/-/commit/bc783277aa0575325d298944cef7b57b596265a0.diff";
+      hash = "sha256-HuZqos0Qcy3onUD1BfizYkbWSTxj0dpQIlU4QOXDBTA=";
+    })
+  ];
+
+  #dontStrip = true; # FIXME: TMP
 
-  outputs = [ "out" "dev" ];
+  outputs = [ "out" "dev" "config_py" ];
 
   # Path fixups for the NixOS service.
   postPatch = ''
     patch meson.build <<EOF
-    @@ -50,2 +50,2 @@
+    @@ -50,2 +50,3 @@
     -systemd_work_dir = prefix / get_option('localstatedir') / 'lib' / 'knot-resolver'
     -systemd_cache_dir = prefix / get_option('localstatedir') / 'cache' / 'knot-resolver'
     +systemd_work_dir  = '/var/lib/knot-resolver'
     +systemd_cache_dir = '/var/cache/knot-resolver'
+    +run_dir = '/run/knot-resolver'
     EOF
-
-    # ExecStart can't be overwritten in overrides.
-    # We need that to use wrapped executable and correct config file.
-    sed '/^ExecStart=/d' -i systemd/kresd@.service.in
-
-    # On x86_64-darwin loading by soname fails to find the libs, surprisingly.
-    # Even though they should already be loaded and they're in RPATH, too.
-    for f in daemon/lua/{kres,zonefile}.lua; do
-      substituteInPlace "$f" \
-        --replace "ffi.load(" "ffi.load('${lib.getLib knot-dns}/lib/' .. "
-    done
   ''
     # some tests have issues with network sandboxing, apparently
   + optionalString doInstallCheck ''
@@ -70,6 +73,7 @@ unwrapped = stdenv.mkDerivation rec {
     ;
 
   mesonFlags = [
+    #"--buildtype=debug" # FIXME: TMP
     "-Dkeyfile_default=${dns-root-data}/root.ds"
     "-Droot_hints=${dns-root-data}/root.hints"
     "-Dinstall_kresd_conf=disabled" # not really useful; examples are inside share/doc/
@@ -83,8 +87,8 @@ unwrapped = stdenv.mkDerivation rec {
   ;
 
   postInstall = ''
+    cp -r ./python "$config_py"
     rm "$out"/lib/libkres.a
-    rm "$out"/lib/knot-resolver/upgrade-4-to-5.lua # not meaningful on NixOS
   '' + optionalString stdenv.hostPlatform.isLinux ''
     rm -r "$out"/lib/sysusers.d/ # ATM more likely to harm than help
   '';
@@ -124,6 +128,7 @@ wrapped-full = runCommand unwrapped.name
     makeWrapper '${unwrapped}/bin/kresd' "$out"/bin/kresd \
       --set LUA_PATH  "$LUA_PATH" \
       --set LUA_CPATH "$LUA_CPATH"
+    ln -sr '${unwrapped}/bin/kres-cache-gc' "$out"/bin/
 
     ln -sr '${unwrapped}/share' "$out"/
     ln -sr '${unwrapped}/lib'   "$out"/ # useful in NixOS service
diff --git a/pkgs/servers/dns/knot-resolver/manager.nix b/pkgs/servers/dns/knot-resolver/manager.nix
new file mode 100644
index 000000000000..474a41745d87
--- /dev/null
+++ b/pkgs/servers/dns/knot-resolver/manager.nix
@@ -0,0 +1,44 @@
+{ lib, knot-resolver, writeText, python3 }:
+
+with python3.pkgs;
+
+buildPythonPackage rec {
+  pname = "knot-resolver";
+  inherit (knot-resolver) version src;
+
+  patches = [
+      # Rewrap the two supervisor's binaries, so that they obtain access to python modules
+      # defined in the manager.  Those are then used as extensions of supervisord.
+      # Manager needs this fixed bin/supervisord on its $PATH.
+      (writeText "rewrap-supervisor.patch" ''
+        --- a/setup.py
+        +++ b/setup.py
+        @@ -30,2 +30,4 @@
+         {'console_scripts': ['knot-resolver = knot_resolver.manager.main:main',
+        +                     'supervisord = supervisor.supervisord:main',
+        +                     'supervisorctl = supervisor.supervisorctl:main',
+                              'kresctl = knot_resolver.client.main:main']}
+      '')
+  ];
+
+  # Propagate meson config from the C part to the python part.
+  postPatch = ''
+    cp '${knot-resolver.config_py}'/knot_resolver/constants.py ./python/knot_resolver/constants.py
+  '';
+
+  # Deps can be seen in ./manager/pyproject.toml
+  propagatedBuildInputs = [
+    aiohttp
+    jinja2
+    pyyaml
+    prometheus-client
+    supervisor
+  ];
+
+  doCheck = false; # FIXME
+  checkInputs = [ pytestCheckHook pytest-asyncio pyparsing ];
+
+  meta = with lib; { #FIXME
+    maintainers = [ maintainers.vcunat /* upstream developer */ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 757459aa5645..bcfb29919523 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24696,6 +24696,7 @@ with pkgs;
   knot-resolver = callPackage ../servers/dns/knot-resolver {
     systemd = systemdMinimal; # in closure already anyway
   };
+  knot-resolver-manager = callPackage ../servers/dns/knot-resolver/manager.nix { };
 
   rdkafka = callPackage ../development/libraries/rdkafka { };
 
