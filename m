From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.ics: remove pep8 from tests
Date: Thu, 10 Dec 2020 17:47:50 +0000
Message-ID: <106579.patch.0e0e02126fbd@nixpkgs.nixlore.dev>
In-Reply-To: <106579@nixpkgs.nixlore.dev>
References: <106579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106579/commits/0e0e02126fbdcb6f5907bd0241ff9eaa1a28bc4e
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ics/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/ics/default.nix b/pkgs/development/python-modules/ics/default.nix
index 9254cee65ab7..30661c9bc91a 100644
--- a/pkgs/development/python-modules/ics/default.nix
+++ b/pkgs/development/python-modules/ics/default.nix
@@ -20,6 +20,7 @@ buildPythonPackage rec {
   postPatch = ''
     substituteInPlace requirements.txt \
       --replace "arrow>=0.11,<0.15" "arrow"
+    substituteInPlace setup.cfg --replace "--pep8" ""
   '';
 
   checkInputs = [ pytestCheckHook pytest-flakes ];
