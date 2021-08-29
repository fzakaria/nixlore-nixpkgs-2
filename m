From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/37] meson: introduce NIX_MESON_DEPENDENCY_STATIC to force static linking
Date: Sun, 29 Aug 2021 17:59:34 +0000
Message-ID: <136107.patch.0bce2e5e187d@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107/commits/0bce2e5e187d5716c3b9754456a9e37d9e623d64
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/meson/default.nix      |  6 ++++++
 .../meson/nix-force-dependency-static.patch     | 17 +++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/tools/build-managers/meson/nix-force-dependency-static.patch

diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
index de82609a5486..60ab7605944e 100644
--- a/pkgs/development/tools/build-managers/meson/default.nix
+++ b/pkgs/development/tools/build-managers/meson/default.nix
@@ -57,6 +57,12 @@ python3.pkgs.buildPythonApplication rec {
     # unsandboxed non-NixOS builds, see:
     # https://github.com/NixOS/nixpkgs/issues/86131#issuecomment-711051774
     ./boost-Do-not-add-system-paths-on-nix.patch
+
+    # This allows statically built derivations to use
+    # NIX_MESON_DEPENDENCY_STATIC = true which will force meson
+    # to link all dependencies statically (as if all calls to meson's
+    # dependency function were made with the static: true option.
+    ./nix-force-dependency-static.patch
   ];
 
   setupHook = ./setup-hook.sh;
diff --git a/pkgs/development/tools/build-managers/meson/nix-force-dependency-static.patch b/pkgs/development/tools/build-managers/meson/nix-force-dependency-static.patch
new file mode 100644
index 000000000000..64138988259d
--- /dev/null
+++ b/pkgs/development/tools/build-managers/meson/nix-force-dependency-static.patch
@@ -0,0 +1,17 @@
+Seulement dans b: :
+diff --color -ur a/mesonbuild/dependencies/base.py b/mesonbuild/dependencies/base.py
+--- a/mesonbuild/dependencies/base.py	2021-02-01 21:35:16.000000000 +0100
++++ b/mesonbuild/dependencies/base.py	2021-08-21 19:17:34.680964003 +0200
+@@ -339,7 +339,11 @@
+             self.version_reqs = [self.version_reqs]
+         self.required = kwargs.get('required', True)
+         self.silent = kwargs.get('silent', False)
+-        self.static = kwargs.get('static', False)
++        if 'NIX_MESON_DEPENDENCY_STATIC' in os.environ:
++            self.static = True
++            mlog.log("Forcing static building on typename ", type_name)
++        else:
++            self.static = kwargs.get('static', False)
+         if not isinstance(self.static, bool):
+             raise DependencyException('Static keyword must be boolean')
+         # Is this dependency to be run on the build platform?
