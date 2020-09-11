From: "Maxim Krivchikov" <maxim.krivchikov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.python-docx: run behave tests
Date: Fri, 11 Sep 2020 06:22:38 +0000
Message-ID: <97737.patch.e257c87c3633@nixpkgs.nixlore.dev>
In-Reply-To: <97737@nixpkgs.nixlore.dev>
References: <97737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97737/commits/e257c87c363318c3633045e186e7a9590f0f85a6
X-GitHub-Login: maxxk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously the problematic "behave" dependency
was not even used at checkPhase.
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
