From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/79] nixos/containers-next: add support for `LoadCredential=`
Date: Tue, 05 Oct 2021 19:46:44 +0000
Message-ID: <140669.patch.b769a0a64890@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/b769a0a6489024e8466d31c1d19b9d8f26f29e67
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With user-namespacing set to `pick`[1], bind-mounts will always be owned
by `nouser:nogroup`. This is a problem for secrets since these shouldn't
be world-readable and with a `nouser:nogroup` from another
user-namespace (the `root` inside container isn't an actual `root`
anymore) the secrets would be unreadable.

To work around this, `LoadCredential=` can be used. In fact, using
`--load-credential` - unfortunately there's no switch for
`.nspawn`-units - passes a secret into a container where it can be
re-used by using the host's credential-ID as `path` in a `.service`-file
inside the container.

So basically

    {
      nixos.containers.instances.foo.credentials = [
        { id = "foo"; path = "/run/secrets/foo";}
      ];
    }

makes the secret available as `/run/host/credentials/foo` and by
specifying

    LoadCredential=foo:foo

in `example.service`, the credential will be readable by the `ExecStart=`
inside `example.service` from `/run/credentials/example.service/foo`.

[1] https://www.freedesktop.org/software/systemd/man/systemd-nspawn.html#--private-users=
---
 nixos/modules/system/boot/systemd-nspawn.nix  |  9 ----
 .../virtualisation/containers-next.nix        | 47 ++++++++++++++++++-
 nixos/tests/containers-next.nix               | 11 +++++
 3 files changed, 57 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/system/boot/systemd-nspawn.nix b/nixos/modules/system/boot/systemd-nspawn.nix
index fccb6471b8e6..667fa979e011 100644
--- a/nixos/modules/system/boot/systemd-nspawn.nix
+++ b/nixos/modules/system/boot/systemd-nspawn.nix
@@ -6,7 +6,6 @@ with lib;
 
 let
   cfg = config.systemd.nspawn;
-
   checkExec = checkUnitConfig "Exec" [
     (assertOnlyFields [
       "Boot" "ProcessTwo" "Parameters" "Environment" "User" "WorkingDirectory"
@@ -156,14 +155,6 @@ in {
         })
         {
           systemd.targets.multi-user.wants = [ "machines.target" ];
-
-          # Workaround for https://github.com/NixOS/nixpkgs/pull/67232#issuecomment-531315437 and https://github.com/systemd/systemd/issues/13622
-          # Once systemd fixes this upstream, we can re-enable -U
-          systemd.services."systemd-nspawn@".serviceConfig.ExecStart = [
-            ""  # deliberately empty. signals systemd to override the ExecStart
-            # Only difference between upstream is that we do not pass the -U flag
-            "${config.systemd.package}/bin/systemd-nspawn --quiet --keep-unit --boot --network-veth --settings=override --machine=%i"
-          ];
         }
       ];
 }
diff --git a/nixos/modules/virtualisation/containers-next.nix b/nixos/modules/virtualisation/containers-next.nix
index d80a0ea89195..5283dc20f0d5 100644
--- a/nixos/modules/virtualisation/containers-next.nix
+++ b/nixos/modules/virtualisation/containers-next.nix
@@ -304,6 +304,47 @@ in {
             '';
           };
 
+          credentials = mkOption {
+            type = types.listOf (types.submodule {
+              options = {
+                id = mkOption {
+                  type = types.str;
+                  description = ''
+                    ID of the credential under which the credential can be referenced by services
+                    inside the container.
+                  '';
+                };
+                path = mkOption {
+                  type = types.str;
+                  description = ''
+                    Path or ID of the credential passed to the container.
+                  '';
+                };
+              };
+            });
+            apply = concatMapStringsSep " " ({ id, path }: "--load-credential=${id}:${path}");
+            default = [];
+            description = ''
+              Credentials using the <literal>LoadCredential=</literal>-feature from
+              <citerefentry><refentrytitle>systemd.exec</refentrytitle><manvolnum>5</manvolnum>
+              </citerefentry>. These will be passed to the container's service-manager
+              and can be used in a service inside a container like
+
+              <programlisting>
+              {
+                <xref linkend="opt-systemd.services._name_.serviceConfig" />.LoadCredential = "foo:foo";
+              }
+              </programlisting>
+
+              where <literal>foo</literal> is the
+              <xref linkend="opt-nixos.containers.instances._name_.credentials._.id" /> of the
+              credential passed to the container.
+
+              See also <citerefentry><refentrytitle>systemd-nspawn</refentrytitle>
+              <manvolnum>1</manvolnum></citerefentry>.
+            '';
+          };
+
           activation = {
             strategy = mkOption {
               type = types.enum [ "none" "reload" "restart" "dynamic" ];
@@ -497,7 +538,7 @@ in {
       targets.machines.wants = map (x: "systemd-nspawn@${x}.service") (attrNames cfg);
       services = listToAttrs (flip map (attrNames cfg) (container:
         let
-          inherit (cfg.${container}) activation;
+          inherit (cfg.${container}) activation credentials;
         in nameValuePair "systemd-nspawn@${container}" {
           preStart = mkBefore ''
             mkdir -p /var/lib/machines/${container}/{etc,var,nix/var/nix}
@@ -531,6 +572,10 @@ in {
                 "block-device-mapper rw"
               ];
               X-ActivationStrategy = activation.strategy;
+              ExecStart = [
+                ""
+                "${config.systemd.package}/bin/systemd-nspawn ${credentials} --quiet --keep-unit --boot --network-veth --settings=override --machine=%i"
+              ];
             }
             (mkIf (elem activation.strategy [ "reload" "dynamic" ]) {
               ExecReload = if activation.reloadScript != null
diff --git a/nixos/tests/containers-next.nix b/nixos/tests/containers-next.nix
index 5487180e2761..05100750bf6a 100644
--- a/nixos/tests/containers-next.nix
+++ b/nixos/tests/containers-next.nix
@@ -173,6 +173,12 @@ in {
             ];
         };
         network.v6.addrPool = lib.mkForce [];
+        credentials = [
+          {
+            id = "snens";
+            path = "${pkgs.writeText "totallysecret" "abc"}";
+          }
+        ];
         config = { pkgs, ... }: {
           environment.systemPackages = [ pkgs.tcpdump pkgs.tmux pkgs.dnsutils ];
           networking.firewall.allowedTCPPorts = [ 80 ];
@@ -374,6 +380,11 @@ in {
             "systemd-run -M publicnet --pty --quiet -- /bin/sh --login -c 'ping fd23::1 -c3 >&2'"
         )
 
+    with subtest("Credentials"):
+        server.succeed(
+            "systemd-run -M container0 --pty --quiet /bin/sh --login -c 'test -e /run/host/credentials/snens'"
+        )
+
     server.succeed("machinectl poweroff container0")
     server.succeed("machinectl poweroff container1")
     server.succeed("machinectl poweroff publicnet")
