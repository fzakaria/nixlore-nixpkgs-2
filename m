From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] credslayer: 0.1.2 -> 0.1.3
Date: Fri, 04 Nov 2022 08:21:49 +0000
Message-ID: <199480.patch.c88f0e02cb3f@nixpkgs.nixlore.dev>
In-Reply-To: <199480@nixpkgs.nixlore.dev>
References: <199480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199480/commits/c88f0e02cb3f358c6acc1a55f0bad86162e7d1b4
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove `broken` marker. Update fixed pyshark incompatibility.

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/tools/security/credslayer/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/security/credslayer/default.nix b/pkgs/tools/security/credslayer/default.nix
index f43e216868ce..5622e9bd51f9 100644
--- a/pkgs/tools/security/credslayer/default.nix
+++ b/pkgs/tools/security/credslayer/default.nix
@@ -6,13 +6,13 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "credslayer";
-  version = "0.1.2";
+  version = "0.1.3";
 
   src = fetchFromGitHub {
     owner = "ShellCode33";
     repo = "CredSLayer";
     rev = "v${version}";
-    sha256 = "1rbfy0h9c2gra1r2b39kngj3m7g177nmzzs5xy9np8lxixrh17pc";
+    hash = "sha256-gryV9MHULY6ZHy6YDFQDIkZsfIX8La0tHT0vrrQJNDQ=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
@@ -47,9 +47,6 @@ python3.pkgs.buildPythonApplication rec {
     description = "Extract credentials and other useful info from network captures";
     homepage = "https://github.com/ShellCode33/CredSLayer";
     license = with licenses; [ gpl3Only ];
-    maintainers = with maintainers; [ fab ];
-    # Upstream issue https://github.com/ShellCode33/CredSLayer/issues/16
-    # This package works only with pyshark < 0.5
-    broken = true;
+    maintainers = with maintainers; [ fab gador ];
   };
 }
