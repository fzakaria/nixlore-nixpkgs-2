From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/39] bonfire: remove after being marked broken for over two years
Date: Sun, 03 Apr 2022 11:46:45 +0000
Message-ID: <167027.patch.00514a0289d0@nixpkgs.nixlore.dev>
In-Reply-To: <167027@nixpkgs.nixlore.dev>
References: <167027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167027/commits/00514a0289d061c5217c997328b351b71d708247
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was marked in commit 128d6068cb2c1951ed23f1fd962c0cd94cbc14e8 by Jonathan Ringer on 2019-12-22 (commited on 2019-12-30)
---
 pkgs/tools/misc/bonfire/default.nix | 49 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 --
 2 files changed, 51 deletions(-)
 delete mode 100644 pkgs/tools/misc/bonfire/default.nix

diff --git a/pkgs/tools/misc/bonfire/default.nix b/pkgs/tools/misc/bonfire/default.nix
deleted file mode 100644
index f71d8a8b8ef3..000000000000
--- a/pkgs/tools/misc/bonfire/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ lib, python3Packages, fetchFromGitHub }:
-
-with python3Packages;
-
-buildPythonApplication rec {
-  pname = "bonfire";
-  version = "unstable-2017-01-19";
-
-  # use latest git version with --endpoint flag
-  # https://github.com/blue-yonder/bonfire/pull/18
-  src = fetchFromGitHub {
-    owner = "blue-yonder";
-    repo = pname;
-    rev = "d0af9ca10394f366cfa3c60f0741f1f0918011c2";
-    sha256 = "193zcvzbhxwwkwbgmnlihhhazwkajycxf4r71jz1m12w301sjhq5";
-  };
-
-  postPatch = ''
-    # https://github.com/blue-yonder/bonfire/pull/24
-    substituteInPlace requirements.txt \
-      --replace "arrow>=0.5.4,<0.8" "arrow>=0.5.4" \
-      --replace "keyring>=9,<10"    "keyring>=9" \
-      --replace "click>=3.3,<7"     "click>=3.3"
-    # pip fails when encountering the git hash for the package version
-    substituteInPlace setup.py \
-      --replace "version=version," "version='${version}',"
-    # remove extraneous files
-    substituteInPlace setup.cfg \
-      --replace "data_files = *.rst, *.txt" ""
-  '';
-
-  buildInputs = [ httpretty pytest pytest-cov ];
-
-  preCheck = ''
-    # fix compatibility with pytest 4
-    substituteInPlace setup.cfg --replace "[pytest]" "[tool:pytest]"
-  '';
-
-  propagatedBuildInputs = [ arrow click keyring parsedatetime requests six termcolor ];
-
-  meta = with lib; {
-    homepage = "https://pypi.python.org/pypi/bonfire";
-    description = "CLI Graylog Client with Follow Mode";
-    license = licenses.bsd3;
-    maintainers = [ maintainers.womfoo ];
-    platforms = platforms.linux;
-    broken = true; # no longer compatible with new arrow package
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 86d7bad15123..b6946cb5e36e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1677,8 +1677,6 @@ with pkgs;
 
   bonnie = callPackage ../tools/filesystems/bonnie { };
 
-  bonfire = callPackage ../tools/misc/bonfire { };
-
   botamusique = callPackage ../tools/audio/botamusique { };
 
   boulder = callPackage ../tools/admin/boulder { };
