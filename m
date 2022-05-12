From: "Babbaj" <babbaj45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockutil: use python2 from nix
Date: Thu, 12 May 2022 17:29:14 +0000
Message-ID: <172723.patch.8868b1f69b02@nixpkgs.nixlore.dev>
In-Reply-To: <172723@nixpkgs.nixlore.dev>
References: <172723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172723/commits/8868b1f69b02eba06196f30428f470d5b85bbcad
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/dockutil/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/dockutil/default.nix b/pkgs/os-specific/darwin/dockutil/default.nix
index d937ce8fd12a..1bebf6fa9598 100644
--- a/pkgs/os-specific/darwin/dockutil/default.nix
+++ b/pkgs/os-specific/darwin/dockutil/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub }:
+{ lib, stdenv, fetchFromGitHub, python2 }:
 
 stdenv.mkDerivation rec {
   pname = "dockutil";
@@ -11,6 +11,11 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-8tDkueCTCtvxc7owp3K9Tsrn4hL79CM04zBNv7AcHgA=";
   };
 
+  postPatch = ''
+    substituteInPlace scripts/dockutil \
+      --replace '/usr/bin/python' '${python2}/bin/python'
+  '';
+
   dontBuild = true;
 
   installPhase = ''
