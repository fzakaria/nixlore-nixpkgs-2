From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] khard: Add passthru.tests.version
Date: Mon, 12 Dec 2022 19:01:31 +0000
Message-ID: <205818.patch.33881cc55864@nixpkgs.nixlore.dev>
In-Reply-To: <205818@nixpkgs.nixlore.dev>
References: <205818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205818/commits/33881cc55864ebfa5c0bcb21d2ebf30338000de3
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/khard/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/khard/default.nix b/pkgs/applications/misc/khard/default.nix
index 6ed433198f5b..d4e6e8a47201 100644
--- a/pkgs/applications/misc/khard/default.nix
+++ b/pkgs/applications/misc/khard/default.nix
@@ -1,4 +1,4 @@
-{ lib, python3 }:
+{ lib, python3, khard, testers }:
 
 python3.pkgs.buildPythonApplication rec {
   version = "0.18.0";
@@ -33,6 +33,8 @@ python3.pkgs.buildPythonApplication rec {
 
   pythonImportsCheck = [ "khard" ];
 
+  passthru.tests.version = testers.testVersion { package = khard; };
+
   meta = {
     homepage = "https://github.com/scheibler/khard";
     description = "Console carddav client";
