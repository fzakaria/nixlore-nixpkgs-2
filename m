From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.cython: Force regeneration of generated code in sdists
Date: Sun, 02 Apr 2023 19:36:43 +0000
Message-ID: <224390.patch.c8ece5516e7e@nixpkgs.nixlore.dev>
In-Reply-To: <224390@nixpkgs.nixlore.dev>
References: <224390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224390/commits/c8ece5516e7e0734842039913fa404ea0836f69b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lots of python packages seem to ship their source distributions with
generated code. In recent cython versions there is a way to force a
regeneration of these files and using it sounds generally sounds like a
good thing.

If it turns out, that this causes problems on individual packages,
setting `dontForceRegenCython` will prevent the regeneration.

Added in 3.0.0a11 and backported to 2.9.34, so both cython versions we
ship right now support this flag.
---
 pkgs/development/python-modules/Cython/default.nix   | 4 ++++
 pkgs/development/python-modules/Cython/setup-hook.sh | 3 +++
 2 files changed, 7 insertions(+)
 create mode 100644 pkgs/development/python-modules/Cython/setup-hook.sh

diff --git a/pkgs/development/python-modules/Cython/default.nix b/pkgs/development/python-modules/Cython/default.nix
index f4e8c927ad88..4f4cfea37c34 100644
--- a/pkgs/development/python-modules/Cython/default.nix
+++ b/pkgs/development/python-modules/Cython/default.nix
@@ -74,6 +74,10 @@ in buildPythonPackage rec {
   doCheck = false;
   # doCheck = !stdenv.isDarwin;
 
+  # force regeneration of generated code in source distributions
+  # https://github.com/cython/cython/issues/5089
+  setupHook = ./setup-hook.sh;
+
   meta = {
     changelog = "https://github.com/cython/cython/blob/${version}/CHANGES.rst";
     description = "An optimising static compiler for both the Python programming language and the extended Cython programming language";
diff --git a/pkgs/development/python-modules/Cython/setup-hook.sh b/pkgs/development/python-modules/Cython/setup-hook.sh
new file mode 100644
index 000000000000..c26330a53644
--- /dev/null
+++ b/pkgs/development/python-modules/Cython/setup-hook.sh
@@ -0,0 +1,3 @@
+if [ -z "${dontForceRegenCython-}"]; then
+  export CYTHON_FORCE_REGEN=1
+fi
