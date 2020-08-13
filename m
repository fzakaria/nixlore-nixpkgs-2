From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.trackpy: remove due to prolonged breakage
Date: Thu, 13 Aug 2020 16:02:59 +0000
Message-ID: <95345.patch.9253f24c1348@nixpkgs.nixlore.dev>
In-Reply-To: <95345@nixpkgs.nixlore.dev>
References: <95345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95345/commits/9253f24c1348d45ddce5388df494e0348e5a93d5
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trackpy/default.nix        | 59 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 2 files changed, 61 deletions(-)
 delete mode 100644 pkgs/development/python-modules/trackpy/default.nix

diff --git a/pkgs/development/python-modules/trackpy/default.nix b/pkgs/development/python-modules/trackpy/default.nix
deleted file mode 100644
index 6d198534149d..000000000000
--- a/pkgs/development/python-modules/trackpy/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{ stdenv
-, buildPythonPackage
-, fetchFromGitHub
-, numpy
-, scipy
-, six
-, pandas
-, pyyaml
-, matplotlib
-, pytest
-}:
-
-buildPythonPackage rec {
-  pname = "trackpy";
-  version = "0.4.2";
-
-  src = fetchFromGitHub {
-    owner = "soft-matter";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "16mc22z3104fvygky4gy3gvifjijm42db48v2z1y0fmyf6whi9p6";
-  };
-
-  propagatedBuildInputs = [
-    numpy
-    scipy
-    six
-    pandas
-    pyyaml
-    matplotlib
-  ];
-
-  checkInputs = [
-    pytest
-  ];
-
-  checkPhase = ''
-    ${stdenv.lib.optionalString (stdenv.isDarwin) ''
-    # specifically needed for darwin
-    export HOME=$(mktemp -d)
-    mkdir -p $HOME/.matplotlib
-    echo "backend: ps" > $HOME/.matplotlib/matplotlibrc
-    ''}
-
-    pytest trackpy --ignore trackpy/tests/test_motion.py \
-                   --ignore trackpy/tests/test_feature_saving.py \
-                   --ignore trackpy/tests/test_feature.py \
-                   --ignore trackpy/tests/test_plots.py \
-                   --ignore trackpy/tests/test_legacy_linking.py
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Particle-tracking toolkit";
-    homepage = "https://github.com/soft-matter/trackpy";
-    license = licenses.bsd3;
-    maintainers = [ maintainers.costrouc ];
-    broken = true; # not compatible with latest pandas
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 08ef76a0246a..7765dd7e0bdb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6766,8 +6766,6 @@ in {
 
   traceback2 = callPackage ../development/python-modules/traceback2 { };
 
-  trackpy = callPackage ../development/python-modules/trackpy { };
-
   linecache2 = callPackage ../development/python-modules/linecache2 { };
 
   upass = callPackage ../development/python-modules/upass { };
