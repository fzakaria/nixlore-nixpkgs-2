From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python39Packages.cryptography: remove depedencies which have no mentions in code
Date: Wed, 23 Mar 2022 05:46:18 +0000
Message-ID: <165381.patch.2c7290a1891b@nixpkgs.nixlore.dev>
In-Reply-To: <165381@nixpkgs.nixlore.dev>
References: <165381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165381/commits/2c7290a1891be6c52b8a2c168b0ca185a2eab100
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cryptography/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
index 197d66daa0ba..543c7cb73426 100644
--- a/pkgs/development/python-modules/cryptography/default.nix
+++ b/pkgs/development/python-modules/cryptography/default.nix
@@ -49,10 +49,7 @@ buildPythonPackage rec {
   buildInputs = [ openssl ]
     ++ lib.optionals stdenv.isDarwin [ Security libiconv ];
 
-  propagatedBuildInputs = [
-    packaging
-    six
-  ] ++ lib.optionals (!isPyPy) [
+  propagatedBuildInputs = lib.optionals (!isPyPy) [
     cffi
   ];
 
