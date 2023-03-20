From: "joerdav" <joe.davidson.21111@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xc: 0.1.181 -> 0.2.0
Date: Mon, 20 Mar 2023 10:18:24 +0000
Message-ID: <222166.patch.5c31b1b601ac@nixpkgs.nixlore.dev>
In-Reply-To: <222166@nixpkgs.nixlore.dev>
References: <222166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222166/commits/5c31b1b601ac029998d73ef6108ee2fe6341a7cb
X-GitHub-Login: joerdav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/xc/default.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/xc/default.nix b/pkgs/development/tools/xc/default.nix
index ebdbbc4ac548..6130f82198c2 100644
--- a/pkgs/development/tools/xc/default.nix
+++ b/pkgs/development/tools/xc/default.nix
@@ -1,17 +1,28 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
 
 buildGoModule rec {
   pname = "xc";
-  version = "0.1.181";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "joerdav";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-C6qZdO6+n9BWm69y09kvnEBF45sB6bfOfmteNO2x68I=";
+    sha256 = "sha256-ACOi9MdsHZ7Td8pcYGj6Oy7uE/g/Mx7B+Uqw6K9hIrE=";
   };
 
-  vendorHash = "sha256-cySflcTuAzbFZbtXmzZ98nfY8HUq1UedONTtKP4EICs=";
+  vendorHash = "sha256-YETiKG8/+DFd9paqy58YYzCKZ47cWlhnUWHjrw5CrDI=";
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = ''
+    local INSTALL="$out/bin/xc"
+    installShellCompletion --cmd xc \
+      --bash <(echo "complete -C $INSTALL xc") \
+      --zsh <(echo "complete -o nospace -C $INSTALL xc")
+  '';
 
   meta = with lib; {
     homepage = "https://xcfile.dev/";
