From: "Francesco Mazzoli" <f@mazzo.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add Mathematica 13.1.0
Date: Sun, 02 Oct 2022 17:25:53 +0000
Message-ID: <194102.patch.cba82e9f84ce@nixpkgs.nixlore.dev>
In-Reply-To: <194102@nixpkgs.nixlore.dev>
References: <194102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194102/commits/cba82e9f84ceb7600b01c745ba210444a17cd733
X-GitHub-Login: bitonic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/mathematica/generic.nix  | 2 ++
 pkgs/applications/science/math/mathematica/versions.nix | 7 +++++++
 2 files changed, 9 insertions(+)

diff --git a/pkgs/applications/science/math/mathematica/generic.nix b/pkgs/applications/science/math/mathematica/generic.nix
index 0f4819172cea..f93074600a29 100644
--- a/pkgs/applications/science/math/mathematica/generic.nix
+++ b/pkgs/applications/science/math/mathematica/generic.nix
@@ -112,6 +112,8 @@ in stdenv.mkDerivation {
     libXrender
     libXtst
     libxcb
+    xcbutilkeysyms
+    xcbutilimage
   ]) ++ lib.optional cudaSupport cudaEnv;
 
   wrapProgramFlags = [
diff --git a/pkgs/applications/science/math/mathematica/versions.nix b/pkgs/applications/science/math/mathematica/versions.nix
index 8f056a234270..225ceb6e3b2d 100644
--- a/pkgs/applications/science/math/mathematica/versions.nix
+++ b/pkgs/applications/science/math/mathematica/versions.nix
@@ -1,6 +1,13 @@
 { lib, requireFile }:
 
 let versions = [
+  {
+    version = "13.1.0";
+    lang = "en";
+    language = "English";
+    sha256 = "sha256-LIpGAJ3uTkZgjc0YykwusyyHQKlCnTvrZGStFfSOz60=";
+    installer = "Mathematica_13.1.0_BNDL_LINUX.sh";
+  }
   {
     version = "13.0.1";
     lang = "en";
