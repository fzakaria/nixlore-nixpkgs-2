From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python310Packages.psycopg2cffi: fix build after postgres output split
Date: Sun, 03 Sep 2023 15:34:57 +0000
Message-ID: <253149.patch.a827f7bad837@nixpkgs.nixlore.dev>
In-Reply-To: <253149@nixpkgs.nixlore.dev>
References: <253149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253149/commits/a827f7bad837f75d8f314b96de0f363f3193c1e1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/psycopg2cffi/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/psycopg2cffi/default.nix b/pkgs/development/python-modules/psycopg2cffi/default.nix
index a504c8484ab24..2cdbfc920e4c7 100644
--- a/pkgs/development/python-modules/psycopg2cffi/default.nix
+++ b/pkgs/development/python-modules/psycopg2cffi/default.nix
@@ -21,8 +21,10 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [ postgresql ];
+
+  buildInputs = [ postgresql ];
+
   propagatedBuildInputs = [ six cffi ];
-  nativeCheckInputs = [ pytestCheckHook ];
 
   # NB: The tests need a postgres instance running to test against, and so we
   # disable them.
