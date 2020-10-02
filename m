From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kapowbang: rename from kapow
Date: Fri, 02 Oct 2020 22:10:59 +0000
Message-ID: <99427.patch.86e9142dd627@nixpkgs.nixlore.dev>
In-Reply-To: <99427@nixpkgs.nixlore.dev>
References: <99427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99427/commits/86e9142dd627de0ea785a7d932b9ce9acd14511f
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kapow is an established name of an older project, being packaged in #78407.
Repology and ArchLinux call the Go project kapowbang because its name is "Kapow!":
https://github.com/BBVA/kapow
https://repology.org/projects/?search=kapow
https://aur.archlinux.org/packages/?K=kapow
---
 pkgs/servers/kapow/default.nix     | 26 --------------------------
 pkgs/servers/kapowbang/default.nix | 26 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 +-
 3 files changed, 27 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/servers/kapow/default.nix
 create mode 100644 pkgs/servers/kapowbang/default.nix

diff --git a/pkgs/servers/kapow/default.nix b/pkgs/servers/kapow/default.nix
deleted file mode 100644
index 520af62576e9..000000000000
--- a/pkgs/servers/kapow/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ stdenv, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "kapow";
-  version = "0.5.4";
-
-  subPackages = [ "." ];
-
-  src = fetchFromGitHub {
-    owner = "BBVA";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "09qr631vzlgibz6q64f35lqzz9h1g3gxqfbapkrci5i0n3h04yr4";
-  };
-
-  vendorSha256 = "159s46rhg67mgglaxgddx3k8kssl0cqiq8yjdqgjhhxppf16r7dy";
-
-  doCheck = false;
-
-  meta = with stdenv.lib; {
-    homepage = "https://github.com/BBVA/kapow";
-    description = "Expose command-line tools over HTTP";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ nilp0inter ];
-  };
-}
diff --git a/pkgs/servers/kapowbang/default.nix b/pkgs/servers/kapowbang/default.nix
new file mode 100644
index 000000000000..27c5feb0d8d1
--- /dev/null
+++ b/pkgs/servers/kapowbang/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "kapowbang";
+  version = "0.5.4";
+
+  subPackages = [ "." ];
+
+  src = fetchFromGitHub {
+    owner = "BBVA";
+    repo = "kapow";
+    rev = "v${version}";
+    sha256 = "09qr631vzlgibz6q64f35lqzz9h1g3gxqfbapkrci5i0n3h04yr4";
+  };
+
+  vendorSha256 = "159s46rhg67mgglaxgddx3k8kssl0cqiq8yjdqgjhhxppf16r7dy";
+
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/BBVA/kapow";
+    description = "Expose command-line tools over HTTP";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ nilp0inter ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0c050e7a3ea2..ca8fcef95931 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16550,7 +16550,7 @@ in
 
   jitsi-videobridge = callPackage ../servers/jitsi-videobridge { };
 
-  kapow = callPackage ../servers/kapow { };
+  kapowbang = callPackage ../servers/kapowbang { };
 
   keycloak = callPackage ../servers/keycloak { };
 
