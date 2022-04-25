From: "Armeen Mahdian" <mahdianarmeen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lookatme: remove
Date: Mon, 25 Apr 2022 00:09:15 +0000
Message-ID: <170162.patch.c83d28b8b439@nixpkgs.nixlore.dev>
In-Reply-To: <170162@nixpkgs.nixlore.dev>
References: <170162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170162/commits/c83d28b8b439af732b4a4b96ea72d40f88a4f0bc
X-GitHub-Login: armeenm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/lookatme/default.nix | 67 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 -
 2 files changed, 69 deletions(-)
 delete mode 100644 pkgs/tools/misc/lookatme/default.nix

diff --git a/pkgs/tools/misc/lookatme/default.nix b/pkgs/tools/misc/lookatme/default.nix
deleted file mode 100644
index 7d2f7338ec24..000000000000
--- a/pkgs/tools/misc/lookatme/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{ lib, python3, fetchFromGitHub }:
-
-let
-  py = python3.override {
-    packageOverrides = self: super: {
-      self = py;
-      # use click 7
-      click = self.callPackage ../../../development/python2-modules/click/default.nix { };
-      # needs pyyaml 5
-      pyyaml = super.pyyaml.overridePythonAttrs (oldAttrs: rec {
-        name = "${oldAttrs.pname}-${version}";
-        version = "5.4.1";
-        src = fetchFromGitHub {
-          owner = "yaml";
-          repo = "pyyaml";
-          rev = version;
-          sha256 = "sha256-VUqnlOF/8zSOqh6JoEYOsfQ0P4g+eYqxyFTywgCS7gM=";
-        };
-        checkPhase = ''
-          runHook preCheck
-          PYTHONPATH="tests/lib3:$PYTHONPATH" ${self.python.interpreter} -m test_all
-          runHook postCheck
-        '';
-      });
-    };
-  };
-in
-with py.pkgs;
-
-buildPythonApplication rec {
-  pname = "lookatme";
-  version = "2.3.2";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-qIZMkgOm5jXmxTFLTqMBhpLBhfCL8xvUxxqpS6NjcVw=";
-  };
-
-  checkInputs = [
-    pytest-mock
-    pytestCheckHook
-    six
-  ];
-
-  disabledTests = [
-    # https://github.com/d0c-s4vage/lookatme/issues/126
-    "test_sanity_check_that_errors_are_detected"
-    "test_styles_defaults"
-  ];
-
-  propagatedBuildInputs = [
-    click
-    pyyaml
-    pygments
-    marshmallow
-    mistune
-    urwid
-  ];
-
-  meta = with lib; {
-    description = "An interactive, terminal-based markdown presenter";
-    homepage = "https://github.com/d0c-s4vage/lookatme";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ameer ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b9fef9911001..9c898f0d0399 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27690,8 +27690,6 @@ with pkgs;
     inherit (luajitPackages) luafilesystem;
   };
 
-  lookatme = callPackage ../tools/misc/lookatme {};
-
   looking-glass-client = callPackage ../applications/virtualization/looking-glass-client { };
 
   ltc-tools = callPackage ../applications/audio/ltc-tools { };
