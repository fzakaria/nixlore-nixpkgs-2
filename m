From: "Daniel Baker" <daniel.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] build inputs need to be propagated for runtime.
Date: Mon, 24 Oct 2022 13:41:53 +0000
Message-ID: <197551.patch.c57312027c4b@nixpkgs.nixlore.dev>
In-Reply-To: <197551@nixpkgs.nixlore.dev>
References: <197551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197551/commits/c57312027c4bd70faa37bb6e9594ef1db25e5063
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/testbook/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/testbook/default.nix b/pkgs/development/python-modules/testbook/default.nix
index 6c13af52bed3..3ef95b2e8d54 100644
--- a/pkgs/development/python-modules/testbook/default.nix
+++ b/pkgs/development/python-modules/testbook/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     sha256 = "sha256-qaDgae/5TRpjmjOf7aom7TC5HLHp0PHM/ds47AKtq8U=";
   };
 
-  nativeBuildInputs = [
+  propagatedBuildInputs = [
     nbclient
     nbformat
   ];
