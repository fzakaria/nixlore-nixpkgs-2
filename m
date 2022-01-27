From: "Mrinal Purohit" <github@mrinalpurohit.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gping: add test
Date: Thu, 27 Jan 2022 08:42:30 +0000
Message-ID: <156969.patch.de4b6944e02c@nixpkgs.nixlore.dev>
In-Reply-To: <156969@nixpkgs.nixlore.dev>
References: <156969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156969/commits/de4b6944e02c93cae19635fa0c64f7b3aeaba28c
X-GitHub-Login: iAmMrinal0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/gping/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/networking/gping/default.nix b/pkgs/tools/networking/gping/default.nix
index 7d4409149ec9..4703aaf0e086 100644
--- a/pkgs/tools/networking/gping/default.nix
+++ b/pkgs/tools/networking/gping/default.nix
@@ -21,6 +21,11 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = lib.optionals stdenv.isDarwin [ libiconv Security ];
 
+  doInstallCheck = true;
+  installCheckPhase = ''
+    $out/bin/gping --version | grep "${version}"
+  '';
+
   meta = with lib; {
     description = "Ping, but with a graph";
     homepage = "https://github.com/orf/gping";
