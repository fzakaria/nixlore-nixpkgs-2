From: "P. R. d. O" <d.ol.rod@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] btnx-config: init at 2020-12-28
Date: Sat, 16 Jan 2021 17:53:37 +0000
Message-ID: <109554.patch.b62c24025bd3@nixpkgs.nixlore.dev>
In-Reply-To: <109554@nixpkgs.nixlore.dev>
References: <109554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109554/commits/b62c24025bd315aad0dc9e95cfd7983e879a98f8
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ec64c07b9cc8..098294823cfc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -167,6 +167,10 @@ in
     deps = [ innoextract file-rename ]; }
     ../build-support/setup-hooks/gog-unpack.sh;
 
+  btnx-config = callPackage ../applications/misc/btnx-config {
+    inherit (gnome2) libglade;
+  };
+
   buildEnv = callPackage ../build-support/buildenv { }; # not actually a package
 
   # TODO: eventually migrate everything to buildFHSUserEnvBubblewrap
@@ -176,8 +180,6 @@ in
 
   buildMaven = callPackage ../build-support/build-maven.nix {};
 
-  btnx-config = callPackage ../applications/misc/btnx-config { };
-
   castget = callPackage ../applications/networking/feedreaders/castget { };
 
   castxml = callPackage ../development/tools/castxml { };
