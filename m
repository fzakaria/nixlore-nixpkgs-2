From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] pmix: remove libtool .la files
Date: Sun, 08 Oct 2023 09:23:40 +0000
Message-ID: <259736.patch.47c6341abbaa@nixpkgs.nixlore.dev>
In-Reply-To: <259736@nixpkgs.nixlore.dev>
References: <259736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259736/commits/47c6341abbaa6699835f5ae78c1328e8d782eac4
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libtool files are not needed. Clear the .la files from
the output to reduce the number files.
---
 pkgs/development/libraries/pmix/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/pmix/default.nix b/pkgs/development/libraries/pmix/default.nix
index 372e2655a87e..3f1b2e2cf368 100644
--- a/pkgs/development/libraries/pmix/default.nix
+++ b/pkgs/development/libraries/pmix/default.nix
@@ -32,6 +32,10 @@ stdenv.mkDerivation rec {
     ./autogen.pl
   '';
 
+  postInstall = ''
+    find $out/lib/ -name "*.la" -exec rm -f \{} \;
+  '';
+
   enableParallelBuilding = true;
 
   meta = with lib; {
