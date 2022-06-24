From: "Ryan Rix" <ryan@whatthefuck.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] init vsketch at 1.0.0-alpha.0 / 0d937c851ac528bf182d0b71eb42ead525848c60
Date: Fri, 24 Jun 2022 23:39:30 +0000
Message-ID: <178901.patch.5cf831bbd220@nixpkgs.nixlore.dev>
In-Reply-To: <178901@nixpkgs.nixlore.dev>
References: <178901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178901/commits/5cf831bbd2208b199c77715354986507df9f4ce8
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vsketch/default.nix        | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/vsketch/default.nix

diff --git a/pkgs/development/python-modules/vsketch/default.nix b/pkgs/development/python-modules/vsketch/default.nix
new file mode 100644
index 000000000000..a5de74a79dc4
--- /dev/null
+++ b/pkgs/development/python-modules/vsketch/default.nix
@@ -0,0 +1,63 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+
+, poetry-core
+
+, colorama
+, cookiecutter
+, matplotlib
+, multiprocess
+, numpy
+, pnoise
+, pyside2
+, qasync
+, shapely
+, vpype
+, watchfiles
+
+, qt5
+}:
+
+buildPythonPackage rec {
+  pname = "vsketch";
+  version = "1.0.0-alpha.0";
+
+  src = fetchFromGitHub {
+    owner = "abey79";
+    repo = "vsketch";
+    rev = "0d937c851ac528bf182d0b71eb42ead525848c60";
+    sha256 = "sha256-J04/yRAIMuCt6z+FT+bkV+h8sz7igg/mMyVsMOEMJhE="; 
+  };
+
+  format = "pyproject";
+
+  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
+  propagatedNativeBuildInputs = [
+    shapely numpy pyside2 qasync watchfiles
+  ];
+  propagatedBuildInputs = [
+    vpype pnoise 
+    colorama cookiecutter matplotlib multiprocess 
+
+    poetry-core
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace 'vpype = {extras = ["all"], git = "https://github.com/abey79/vpype", rev = "6f28cef03ebae5d12420b9c14648bb3588c05e57"}' 'vpype = "^1.10.0"'
+    sed -i '/PySide2/d' pyproject.toml # no idea why there isnt a dist-info written...
+  '';
+
+  dontWrapQtApps = true;
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
+  meta = with lib; {
+    description = "Plotter generative art environment";
+    homepage = "https://github.com/abey79/vsketch/";
+    platforms = platforms.unix;
+    maintainers = with maintainers; [rrix];
+    license = with licenses; [ mit ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f359784aa041..f6769af2bda3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11105,6 +11105,8 @@ in {
 
   vqgan-jax = callPackage ../development/python-modules/vqgan-jax { };
 
+  vsketch = callPackage ../development/python-modules/vsketch { };
+
   vsts = callPackage ../development/python-modules/vsts { };
 
   vsts-cd-manager = callPackage ../development/python-modules/vsts-cd-manager { };
