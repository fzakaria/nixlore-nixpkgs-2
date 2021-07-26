From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] varnish65: init at 6.5.2
Date: Mon, 26 Jul 2021 01:47:18 +0000
Message-ID: <131537.patch.49df287d208b@nixpkgs.nixlore.dev>
In-Reply-To: <131537@nixpkgs.nixlore.dev>
References: <131537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131537/commits/49df287d208b1b6f222e54fdca389613afbe2fa0
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/varnish/default.nix  | 4 ++++
 pkgs/servers/varnish/packages.nix | 5 ++++-
 pkgs/top-level/all-packages.nix   | 4 ++--
 3 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
index 6ee30a701dbe..68ec4e99eadc 100644
--- a/pkgs/servers/varnish/default.nix
+++ b/pkgs/servers/varnish/default.nix
@@ -44,4 +44,8 @@ in
     version = "6.0.7";
     sha256 = "0njs6xpc30nc4chjdm4d4g63bigbxhi4dc46f4az3qcz51r8zl2a";
   };
+  varnish65 = common {
+    version = "6.5.2";
+    sha256 = "041gc22h8cwsb8jw7zdv6yk5h8xg2q0g655m5zhi5jxq35f2sljx";
+  };
 }
diff --git a/pkgs/servers/varnish/packages.nix b/pkgs/servers/varnish/packages.nix
index 622bd8177b67..1932561be8ad 100644
--- a/pkgs/servers/varnish/packages.nix
+++ b/pkgs/servers/varnish/packages.nix
@@ -1,4 +1,4 @@
-{ callPackage, varnish60 }:
+{ callPackage, varnish60, varnish65 }:
 
 {
   varnish60Packages = {
@@ -6,4 +6,7 @@
     digest  = callPackage ./digest.nix   { varnish = varnish60; };
     dynamic = callPackage ./dynamic.nix  { varnish = varnish60; };
   };
+  varnish65Packages = {
+    varnish = varnish65;
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 94a1e6f20f83..78d999341b84 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10148,9 +10148,9 @@ with pkgs;
   valum = callPackage ../development/web/valum { };
 
   inherit (callPackages ../servers/varnish { })
-    varnish60;
+    varnish60 varnish65;
   inherit (callPackages ../servers/varnish/packages.nix { })
-    varnish60Packages;
+    varnish60Packages varnish65Packages;
 
   varnishPackages = varnish63Packages;
   varnish = varnishPackages.varnish;
