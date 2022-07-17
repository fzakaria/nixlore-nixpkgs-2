From: "joel@joellee.org" <joel@joellee.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] initial commit
Date: Sun, 17 Jul 2022 05:47:28 +0000
Message-ID: <181807.patch.0371af07c7fd@nixpkgs.nixlore.dev>
In-Reply-To: <181807@nixpkgs.nixlore.dev>
References: <181807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181807/commits/0371af07c7fd79c1b1d7b2b6efe7a16319a3dc79
X-GitHub-Login: J0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  7 ++++
 pkgs/development/libraries/gotrue/default.nix | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/libraries/gotrue/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 40c834d97518..4103dab93247 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6517,6 +6517,13 @@
     githubId = 66669;
     name = "Jeff Zellner";
   };
+  j0 = {
+    email = "joel@joellee.org";
+    github = "j0";
+    githubId = 8011761;
+    name = "Joel Lee";
+
+  }
   k3a = {
     email = "git+nix@catmail.app";
     name = "Mario Hros";
diff --git a/pkgs/development/libraries/gotrue/default.nix b/pkgs/development/libraries/gotrue/default.nix
new file mode 100644
index 000000000000..d64020c2ae62
--- /dev/null
+++ b/pkgs/development/libraries/gotrue/default.nix
@@ -0,0 +1,42 @@
+{ callPackage
+, lib
+, stdenv
+, fetchurl
+, nixos
+, testers
+, hello
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gotrue";
+  version = "2.8.0";
+
+  src = fetchurl {
+    url = "https://github.com/supabase/gotrue/releases/download/v${finalAttrs.version}/gotrue-v${finalAttrs.version}-arm64.tar.gz";
+    sha256 = "01rsiz20wc8zvw280p7f18hl5h3nhvkd59cklfxnlccqzp924rs4";
+  };
+
+  doCheck = true;
+
+  passthru.tests = {
+    version = testers.testVersion { package = hello; };
+
+    invariant-under-noXlibs =
+      testers.testEqualDerivation
+        "hello must not be rebuilt when environment.noXlibs is set."
+        hello
+        (nixos { environment.noXlibs = true; }).pkgs.hello;
+  };
+
+  passthru.tests.run = callPackage ./test.nix { hello = finalAttrs.finalPackage; };
+
+  meta = with lib; {
+    description = "Standalone Authentication service written in Go";
+    longDescription = "GoTrue is a small open-source API written in golang, that can act as a self-standing API service for handling user registration and authentication for JAM projects.";
+    homepage = "https://github.com/supabase/gotrue";
+    changelog = "https://github.com/supabase/gotrue/releases";
+    license = licenses.mit;
+    maintainers = [ maintainers.j0 ];
+    platforms = platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 44f895c0e448..254124a878c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17823,6 +17823,8 @@ with pkgs;
     stdenv = gccCrossLibcStdenv; # doesn't compile without gcc
   };
 
+  gotrue = callPackage ../development/libraries/gotrue { };
+
   muslCross = musl.override {
     stdenv = crossLibcStdenv;
   };
