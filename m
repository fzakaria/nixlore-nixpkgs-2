From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sing-box: add updateScript
Date: Mon, 27 Mar 2023 00:45:35 +0000
Message-ID: <223321.patch.21877e107c3b@nixpkgs.nixlore.dev>
In-Reply-To: <223321@nixpkgs.nixlore.dev>
References: <223321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223321/commits/21877e107c3be158c957d84403b0a103c095753e
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/sing-box/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/networking/sing-box/default.nix b/pkgs/tools/networking/sing-box/default.nix
index 22176f39f2c0..7b4dccd0f30e 100644
--- a/pkgs/tools/networking/sing-box/default.nix
+++ b/pkgs/tools/networking/sing-box/default.nix
@@ -4,6 +4,7 @@
 , fetchFromGitHub
 , installShellFiles
 , buildPackages
+, nix-update-script
 }:
 
 buildGoModule rec {
@@ -51,6 +52,8 @@ buildGoModule rec {
       --zsh  <(${emulator} $out/bin/sing-box completion zsh )
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib;{
     homepage = "https://sing-box.sagernet.org";
     description = "The universal proxy platform";
