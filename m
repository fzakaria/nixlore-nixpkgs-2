From: "stephenwithph" <stephenwithph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pyenv: init at 1.2.20
Date: Thu, 06 Aug 2020 04:47:18 +0000
Message-ID: <94769.patch.8a1fe8a8a493@nixpkgs.nixlore.dev>
In-Reply-To: <94769@nixpkgs.nixlore.dev>
References: <94769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94769/commits/8a1fe8a8a493fb42d6f2df7018dd46b9d02cd71d
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pyenv/default.nix | 31 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/tools/pyenv/default.nix

diff --git a/pkgs/development/tools/pyenv/default.nix b/pkgs/development/tools/pyenv/default.nix
new file mode 100644
index 000000000000..9c3b1b708989
--- /dev/null
+++ b/pkgs/development/tools/pyenv/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchgit, pkgs }:
+
+stdenv.mkDerivation rec {
+  pname = "pyenv";
+  version = "1.2.20";
+
+  src = fetchgit {
+    url = "https://github.com/pyenv/pyenv.git";
+    rev = "c52d26d8dbc7a0f9c7d4d4f8886fe5d1f7dbd563";
+    sha256 = "1jpi761cnkaxvrk4ym2mb47sdvfbkpa81skhx94ivi13slbm0dzq";
+  };
+
+  buildInputs = [ pkgs.bash ];
+
+  buildPhase = "true";
+  installPhase = ''
+    cp -r ${src} $out
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Simple Python version management";
+    longDescription = ''
+      pyenv lets you easily switch between multiple versions of Python.
+    '';
+    homepage = "https://github.com/pyenv/pyenv";
+    changelog = "https://github.com/pyenv/pyenv/blob/master/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = [ maintainers.stephenwithph ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9eee817b2634..2f24e5243737 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9940,6 +9940,8 @@ in
   pipewire = callPackage ../development/libraries/pipewire {};
   pipewire_0_2 = callPackage ../development/libraries/pipewire/0.2.nix {};
 
+  pyenv = callPackage ../development/tools/pyenv {};
+
   pyradio = callPackage ../applications/radio/pyradio {};
 
   pyrex = pyrex095;
