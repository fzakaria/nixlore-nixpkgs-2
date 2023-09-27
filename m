From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] python3Packages.dogtag-pki: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:04:50 +0000
Message-ID: <257527.patch.b8d9b8af3b1f@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/b8d9b8af3b1fab691d813361749338ea53fe5d4d
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dogtag-pki/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dogtag-pki/default.nix b/pkgs/development/python-modules/dogtag-pki/default.nix
index db41cf80847b..a53030038e68 100644
--- a/pkgs/development/python-modules/dogtag-pki/default.nix
+++ b/pkgs/development/python-modules/dogtag-pki/default.nix
@@ -10,9 +10,8 @@ buildPythonPackage rec {
     sha256 = "sha256-rQSnQPNYr5SyeNbKoFAbnGb2X/8utrfWLa8gu93hy2w=";
   };
 
-  buildInputs = [ cryptography python-ldap ];
   pythonImportsCheck = [ "pki" ];
-  propagatedBuildInputs = [ requests six ];
+  propagatedBuildInputs = [ requests six cryptography python-ldap ];
 
   meta = with lib; {
     description = "An enterprise-class Certificate Authority";
