From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] mdevd: 0.1.5.2 -> 0.1.6.1
Date: Tue, 17 Jan 2023 16:56:02 +0000
Message-ID: <211257.patch.e501092e0721@nixpkgs.nixlore.dev>
In-Reply-To: <211257@nixpkgs.nixlore.dev>
References: <211257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211257/commits/e501092e07216f643fa9b8481564fdb9a0bb3328
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/skaware-packages/mdevd/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/skaware-packages/mdevd/default.nix b/pkgs/development/skaware-packages/mdevd/default.nix
index 2a55676fc767..0c471087750d 100644
--- a/pkgs/development/skaware-packages/mdevd/default.nix
+++ b/pkgs/development/skaware-packages/mdevd/default.nix
@@ -4,8 +4,8 @@ with skawarePackages;
 
 buildPackage {
   pname = "mdevd";
-  version = "0.1.5.2";
-  sha256 = "sha256-RgNys9O6yfNXQVbtfkhhj59KNhy1LESUrZBjJIq0pP8=";
+  version = "0.1.6.1";
+  sha256 = "XAHk55QW22zZk++KkBRii48fC2xkMnWYhIhRL6pUBLE=";
 
   description = "mdev-compatible Linux hotplug manager daemon";
   platforms = lib.platforms.linux;
@@ -21,6 +21,7 @@ buildPackage {
   postInstall = ''
     # remove all mdevd executables from build directory
     rm $(find -type f -mindepth 1 -maxdepth 1 -executable)
+    rm libmdevd.*
 
     mv doc $doc/share/doc/mdevd/html
     mv examples $doc/share/doc/mdevd/examples
