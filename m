From: "Maxim Krivchikov" <maxim.krivchikov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.python-docx: run behave tests
Date: Wed, 23 Sep 2020 14:41:07 +0000
Message-ID: <98569.patch.dc12a5ab74e6@nixpkgs.nixlore.dev>
In-Reply-To: <98569@nixpkgs.nixlore.dev>
References: <98569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98569/commits/dc12a5ab74e6d12bbe7cc0500f3bdba52ab205d9
X-GitHub-Login: maxxk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously the problematic "behave" dependency
was not even used at checkPhase.

(cherry picked from commit f690cacb06c8980b16cd10d1ffd93dcc3d409464)
---
 pkgs/development/python-modules/python-docx/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/python-docx/default.nix b/pkgs/development/python-modules/python-docx/default.nix
index 15ccd45760dd..025a13958cd0 100644
--- a/pkgs/development/python-modules/python-docx/default.nix
+++ b/pkgs/development/python-modules/python-docx/default.nix
@@ -22,6 +22,7 @@ buildPythonPackage rec {
 
   checkPhase = ''
     py.test tests
+    behave --format progress --stop --tags=-wip
   '';
 
   meta = {
