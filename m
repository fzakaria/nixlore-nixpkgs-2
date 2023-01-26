From: "ocfox" <i@ocfox.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] paper-note: fix build
Date: Thu, 26 Jan 2023 10:55:09 +0000
Message-ID: <212759.patch.2e32f5c4443d@nixpkgs.nixlore.dev>
In-Reply-To: <212759@nixpkgs.nixlore.dev>
References: <212759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212759/commits/2e32f5c4443d2cacacd4c645da8fc0f3352731f1
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/paper-note/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/office/paper-note/default.nix b/pkgs/applications/office/paper-note/default.nix
index 18ab6250d028..1c49499e8034 100644
--- a/pkgs/applications/office/paper-note/default.nix
+++ b/pkgs/applications/office/paper-note/default.nix
@@ -44,6 +44,10 @@ stdenv.mkDerivation rec {
     gtksourceview5
   ];
 
+  patchPhase = ''
+    sed -i 's/1.2.0/1.2.1/g' src/meson.build
+  '';
+
   postInstall = ''
     ln -s $out/bin/io.posidon.Paper $out/bin/paper
   '';
