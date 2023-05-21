From: "Gabriel Fontes" <hi@m7.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] headscale: add nixos test to passthru.tests
Date: Sun, 21 May 2023 04:41:31 +0000
Message-ID: <233151.patch.9ad867674ecc@nixpkgs.nixlore.dev>
In-Reply-To: <233151@nixpkgs.nixlore.dev>
References: <233151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233151/commits/9ad867674ecc24359dc10b45fb21960b39ed1c2e
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/headscale/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/headscale/default.nix b/pkgs/servers/headscale/default.nix
index 0c1847542b0e..2c63e4f91a58 100644
--- a/pkgs/servers/headscale/default.nix
+++ b/pkgs/servers/headscale/default.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  nixosTests,
 }:
 buildGoModule rec {
   pname = "headscale";
@@ -31,6 +32,8 @@ buildGoModule rec {
       --zsh <($out/bin/headscale completion zsh)
   '';
 
+  passthru.tests = { inherit (nixosTests) headscale; };
+
   meta = with lib; {
     homepage = "https://github.com/juanfont/headscale";
     description = "An open source, self-hosted implementation of the Tailscale control server";
