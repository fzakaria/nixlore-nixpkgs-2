From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/testing: re-add nixos-run-vms script
Date: Thu, 12 Aug 2021 21:06:14 +0000
Message-ID: <133675.patch.260d9cc7e10e@nixpkgs.nixlore.dev>
In-Reply-To: <133675@nixpkgs.nixlore.dev>
References: <133675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133675/commits/260d9cc7e10e477a60d11e9b44d80fd76a4492ae
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Originally removed in 926fb9396881202e727e5ec1fbf609b64455b388. This
one is actually quite useful for `nixos-build-vms(8)`.
---
 nixos/lib/testing-python.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
index 6369d6ef05d4..070a3a7ddc21 100644
--- a/nixos/lib/testing-python.nix
+++ b/nixos/lib/testing-python.nix
@@ -186,6 +186,12 @@ rec {
           --set startScripts "''${vmStartScripts[*]}" \
           --set testScript "$out/test-script" \
           --set vlans '${toString vlans}'
+
+        ln -s ${testDriver}/bin/nixos-test-driver $out/bin/nixos-run-vms
+        wrapProgram $out/bin/nixos-run-vms \
+          --set startScripts "''${vmStartScripts[*]}" \
+          --set testScript "${pkgs.writeText "start-all" "start_all(); join_all();"}" \
+          --set vlans '${toString vlans}'
       '');
 
   # Make a full-blown test
