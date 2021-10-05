From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/79] nixos/containers-next: only create OS structure in `/var/lib/machines` if it doesn't exist
Date: Tue, 05 Oct 2021 19:46:53 +0000
Message-ID: <140669.patch.c8355e507209@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/c8355e507209775232cc2c5018110ff4da1e9ef3
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because after that, this can screw with permissions if the container is
using a private user-namespace. This actually solves the activation
issues and the `var`-script can still be used in here.
---
 nixos/modules/virtualisation/containers-next/default.nix | 6 ++++--
 nixos/tests/containers-next.nix                          | 4 ++++
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/containers-next/default.nix b/nixos/modules/virtualisation/containers-next/default.nix
index cfb829f20452..e70634ca1b18 100644
--- a/nixos/modules/virtualisation/containers-next/default.nix
+++ b/nixos/modules/virtualisation/containers-next/default.nix
@@ -513,8 +513,10 @@ in {
           inherit (cfg.${container}) activation credentials;
         in nameValuePair "systemd-nspawn@${container}" {
           preStart = mkBefore ''
-            mkdir -p /var/lib/machines/${container}/{etc,var,nix/var/nix}
-            touch /var/lib/machines/${container}/etc/{os-release,machine-id} || true
+            if [ ! -d /var/lib/machines/${container} ]; then
+              mkdir -p /var/lib/machines/${container}/{etc,var,nix/var/nix}
+              touch /var/lib/machines/${container}/etc/{os-release,machine-id} || true
+            fi
           '';
 
           partOf = [ "machines.target" ];
diff --git a/nixos/tests/containers-next.nix b/nixos/tests/containers-next.nix
index a759cc81ccf0..be6c4930a488 100644
--- a/nixos/tests/containers-next.nix
+++ b/nixos/tests/containers-next.nix
@@ -300,6 +300,10 @@ in {
             "curl -sSf 'http://[fd24::2]' | grep -q 'Welcome to nginx'"
         )
 
+        server.succeed(
+            "systemd-run -M container0 --pty --quiet -- /bin/sh --login -c 'test -w /var/empty'"
+        )
+
         client.wait_until_succeeds("ping fd24::2 -c3 >&2")
         client.succeed("curl -sSf 'http://[fd24::2]' | grep -q 'Welcome to nginx'")
 
