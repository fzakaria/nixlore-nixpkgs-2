From: "ran xiao" <ben.xiao@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.thinc: fix build
Date: Tue, 21 Mar 2023 01:48:14 +0000
Message-ID: <222275.patch.101bfc9342d7@nixpkgs.nixlore.dev>
In-Reply-To: <222275@nixpkgs.nixlore.dev>
References: <222275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222275/commits/101bfc9342d731df6860abb10ce6c30ced3ff893
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/thinc/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/thinc/default.nix b/pkgs/development/python-modules/thinc/default.nix
index 8deba357004e..377d28d6a615 100644
--- a/pkgs/development/python-modules/thinc/default.nix
+++ b/pkgs/development/python-modules/thinc/default.nix
@@ -71,6 +71,10 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  postPatch = ''
+    substituteInPlace setup.cfg --replace "blis>=0.7.8,<0.8.0" "blis"
+  '';
+
   # Add native extensions.
   preCheck = ''
     export PYTHONPATH=$out/${python.sitePackages}:$PYTHONPATH
