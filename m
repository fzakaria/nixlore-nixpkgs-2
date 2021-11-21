From: =?utf-8?q?Sebasti=C3=A1n_Mancilla?= <smancill@smancill.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyahocorasick: fix build on Hydra (x86_64-darwin)
Date: Sun, 21 Nov 2021 04:12:33 +0000
Message-ID: <146838.patch.ec2ce56bafc3@nixpkgs.nixlore.dev>
In-Reply-To: <146838@nixpkgs.nixlore.dev>
References: <146838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146838/commits/ec2ce56bafc3dbed801e71d40e090e01b5aca6c4
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests need write access to /tmp, which fails on Hydra (x86_64-darwin).
Use $TMPDIR instead.
---
 pkgs/development/python-modules/pyahocorasick/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pyahocorasick/default.nix b/pkgs/development/python-modules/pyahocorasick/default.nix
index 87d1d0c9fc01..7bb2f7c988a9 100644
--- a/pkgs/development/python-modules/pyahocorasick/default.nix
+++ b/pkgs/development/python-modules/pyahocorasick/default.nix
@@ -15,6 +15,11 @@ buildPythonPackage rec {
     sha256 = "13x3718if28l50474xrz1b9709kvnvdg3nzm6y8bh7mc9a4zyss5";
   };
 
+  postPatch = ''
+    substituteInPlace unittests.py \
+        --replace '(tmp, "test.dat")' "(\"$TMPDIR\", \"test.dat\")"
+  '';
+
   checkInputs = [ pytestCheckHook ];
 
   pytestFlagsArray = [ "unittests.py" ];
