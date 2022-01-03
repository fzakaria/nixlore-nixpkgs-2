From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/42] python3Packages.openrazer: make src name independent
Date: Mon, 03 Jan 2022 20:16:48 +0000
Message-ID: <153386.patch.ccfbea2cb653@nixpkgs.nixlore.dev>
In-Reply-To: <153386@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386/commits/ccfbea2cb653502c505918be8a3af9ca47b00db2
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openrazer/pylib.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/openrazer/pylib.nix b/pkgs/development/python-modules/openrazer/pylib.nix
index 5c01e4a6d8eb..415bcea0c9f3 100644
--- a/pkgs/development/python-modules/openrazer/pylib.nix
+++ b/pkgs/development/python-modules/openrazer/pylib.nix
@@ -12,7 +12,7 @@ in
 buildPythonPackage (common // rec {
   pname = "openrazer";
 
-  sourceRoot = "${src.name}/pylib";
+  prePatch = "cd pylib";
 
   propagatedBuildInputs = [
     dbus-python
