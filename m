From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] etebase-server: Fixup after ldap -> python-ldap rename
Date: Sat, 08 Oct 2022 11:26:48 +0000
Message-ID: <195077.patch.05d057ca32cf@nixpkgs.nixlore.dev>
In-Reply-To: <195077@nixpkgs.nixlore.dev>
References: <195077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195077/commits/05d057ca32cf7af99c54ea87309ea956a1ab724c
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/etebase/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/etebase/default.nix b/pkgs/servers/etebase/default.nix
index 8a69645c51ed..f92a533542dc 100644
--- a/pkgs/servers/etebase/default.nix
+++ b/pkgs/servers/etebase/default.nix
@@ -1,6 +1,6 @@
 { lib, fetchFromGitHub, buildPythonPackage, aioredis, aiofiles, django_3
 , fastapi, msgpack, pynacl, typing-extensions
-, withLdap ? true, ldap }:
+, withLdap ? true, python-ldap }:
 
 buildPythonPackage rec {
   pname = "etebase-server";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     msgpack
     pynacl
     typing-extensions
-  ] ++ lib.optional withLdap ldap;
+  ] ++ lib.optional withLdap python-ldap;
 
   installPhase = ''
     mkdir -p $out/bin $out/lib
