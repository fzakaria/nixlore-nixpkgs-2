From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] oauth2_proxy: rename to oauth2-proxy
Date: Sun, 18 Apr 2021 12:24:13 +0000
Message-ID: <119798.patch.d307dad7a812@nixpkgs.nixlore.dev>
In-Reply-To: <119798@nixpkgs.nixlore.dev>
References: <119798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119798/commits/d307dad7a8128080f651a8b735dbcb0438f02df1
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/oauth2-proxy/default.nix | 25 +++++++++++++++++++++++++
 pkgs/servers/oauth2_proxy/default.nix | 25 -------------------------
 pkgs/top-level/aliases.nix            |  1 +
 pkgs/top-level/all-packages.nix       |  2 +-
 4 files changed, 27 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/servers/oauth2-proxy/default.nix
 delete mode 100644 pkgs/servers/oauth2_proxy/default.nix

diff --git a/pkgs/servers/oauth2-proxy/default.nix b/pkgs/servers/oauth2-proxy/default.nix
new file mode 100644
index 000000000000..7c2bcbe4740a
--- /dev/null
+++ b/pkgs/servers/oauth2-proxy/default.nix
@@ -0,0 +1,25 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "oauth2-proxy";
+  version = "7.0.1";
+
+  src = fetchFromGitHub {
+    repo = pname;
+    owner = "oauth2-proxy";
+    sha256 = "sha256-PvoCR+JYaQeHlnO6H75LcY7Lszi1nNNe6SCd3sJJ6R4=";
+    rev = "v${version}";
+  };
+
+  vendorSha256 = "sha256-kclpoZ33JOciP2IUCQZB5idA7rgbWxPPFNwZU+pEJFU=";
+
+  # Taken from https://github.com/oauth2-proxy/oauth2-proxy/blob/master/Makefile
+  buildFlagsArray = ("-ldflags=-X main.VERSION=${version}");
+
+  meta = with lib; {
+    description = "A reverse proxy that provides authentication with Google, Github, or other providers";
+    homepage = "https://github.com/oauth2-proxy/oauth2-proxy/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ yorickvp knl ];
+  };
+}
diff --git a/pkgs/servers/oauth2_proxy/default.nix b/pkgs/servers/oauth2_proxy/default.nix
deleted file mode 100644
index 7c2bcbe4740a..000000000000
--- a/pkgs/servers/oauth2_proxy/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "oauth2-proxy";
-  version = "7.0.1";
-
-  src = fetchFromGitHub {
-    repo = pname;
-    owner = "oauth2-proxy";
-    sha256 = "sha256-PvoCR+JYaQeHlnO6H75LcY7Lszi1nNNe6SCd3sJJ6R4=";
-    rev = "v${version}";
-  };
-
-  vendorSha256 = "sha256-kclpoZ33JOciP2IUCQZB5idA7rgbWxPPFNwZU+pEJFU=";
-
-  # Taken from https://github.com/oauth2-proxy/oauth2-proxy/blob/master/Makefile
-  buildFlagsArray = ("-ldflags=-X main.VERSION=${version}");
-
-  meta = with lib; {
-    description = "A reverse proxy that provides authentication with Google, Github, or other providers";
-    homepage = "https://github.com/oauth2-proxy/oauth2-proxy/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ yorickvp knl ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 78e7c308e7ea..f85218d0eee7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -466,6 +466,7 @@ mapAliases ({
   nologin = shadow; # added 2018-04-25
   nxproxy = nx-libs; # added 2019-02-15
   nylas-mail-bin = throw "nylas-mail-bin was deprecated on 2019-09-11: abandoned by upstream";
+  oauth2_proxy = oauth2-proxy; # added 2021-04-18
   opencascade_oce = opencascade; # added 2018-04-25
   oblogout = throw "oblogout has been removed from nixpkgs, as it's archived upstream."; # added 2019-12-10
   opencl-icd = ocl-icd; # added 2017-01-20
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ad178f83a182..ed4690e73abd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18714,7 +18714,7 @@ in
 
   nsq = callPackage ../servers/nsq { };
 
-  oauth2_proxy = callPackage ../servers/oauth2_proxy {
+  oauth2-proxy = callPackage ../servers/oauth2-proxy {
     buildGoModule = buildGo115Module;
   };
 
