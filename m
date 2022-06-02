From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pythonPackages.softlayer: remove
Date: Thu, 02 Jun 2022 13:33:53 +0000
Message-ID: <175939.patch.fb4e12caf197@nixpkgs.nixlore.dev>
In-Reply-To: <175939@nixpkgs.nixlore.dev>
References: <175939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175939/commits/fb4e12caf197bbe27e3295a43dabaa94a8fbb840
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was only imported for pkgs.lexicon and lexicon uses poetry2nix
now.
---
 .../python-modules/softlayer/default.nix      | 57 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 2 files changed, 59 deletions(-)
 delete mode 100644 pkgs/development/python-modules/softlayer/default.nix

diff --git a/pkgs/development/python-modules/softlayer/default.nix b/pkgs/development/python-modules/softlayer/default.nix
deleted file mode 100644
index b66009639773..000000000000
--- a/pkgs/development/python-modules/softlayer/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{ stdenv
-, lib
-, buildPythonPackage
-, click
-, fetchFromGitHub
-, mock
-, prompt-toolkit
-, ptable
-, pygments
-, pytestCheckHook
-, pythonOlder
-, requests
-, sphinx
-, testtools
-, tkinter
-, urllib3
-}:
-
-buildPythonPackage rec {
-  pname = "softlayer";
-  version = "5.9.9";
-  disabled = pythonOlder "3.5";
-
-  src = fetchFromGitHub {
-    owner = pname;
-    repo = "softlayer-python";
-    rev = "v${version}";
-    sha256 = "sha256-LskPz5KXOi7olb3+DUP9uEFESQeo6ec/ZLx9B/w6Ni0=";
-  };
-
-  propagatedBuildInputs = [
-    click
-    prompt-toolkit
-    ptable
-    pygments
-    requests
-    urllib3
-  ];
-
-  checkInputs = [
-    mock
-    pytestCheckHook
-    sphinx
-    testtools
-    tkinter
-  ];
-
-  pythonImportsCheck = [ "SoftLayer" ];
-
-  meta = with lib; {
-    broken = (stdenv.isLinux && stdenv.isAarch64) || stdenv.isDarwin;
-    description = "Python libraries that assist in calling the SoftLayer API";
-    homepage = "https://github.com/softlayer/softlayer-python";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6982c2687fe3..0759d3d5838c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9773,8 +9773,6 @@ in {
 
   soco = callPackage ../development/python-modules/soco { };
 
-  softlayer = callPackage ../development/python-modules/softlayer { };
-
   solaredge = callPackage ../development/python-modules/solaredge { };
 
   solax = callPackage ../development/python-modules/solax { };
