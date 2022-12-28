From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sing-box: install shell completions
Date: Wed, 28 Dec 2022 07:45:18 +0000
Message-ID: <208069.patch.433a78bcdb65@nixpkgs.nixlore.dev>
In-Reply-To: <208069@nixpkgs.nixlore.dev>
References: <208069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208069/commits/433a78bcdb650335dbc7cf926e07318a2cbea3b9
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/sing-box/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/tools/networking/sing-box/default.nix b/pkgs/tools/networking/sing-box/default.nix
index 731b880af29d..99d320f4f85c 100644
--- a/pkgs/tools/networking/sing-box/default.nix
+++ b/pkgs/tools/networking/sing-box/default.nix
@@ -1,6 +1,9 @@
 { lib
+, stdenv
 , buildGoModule
 , fetchFromGitHub
+, installShellFiles
+, buildPackages
 }:
 
 buildGoModule rec {
@@ -33,6 +36,15 @@ buildGoModule rec {
     "cmd/sing-box"
   ];
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = let emulator = stdenv.hostPlatform.emulator buildPackages; in ''
+    installShellCompletion --cmd sing-box \
+      --bash <(${emulator} $out/bin/sing-box completion bash) \
+      --fish <(${emulator} $out/bin/sing-box completion fish) \
+      --zsh  <(${emulator} $out/bin/sing-box completion zsh )
+  '';
+
   meta = with lib;{
     homepage = "https://sing-box.sagernet.org";
     description = "The universal proxy platform";
