From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] Revert "openldap: disable failing test"
Date: Fri, 02 Dec 2022 14:51:28 +0000
Message-ID: <204116.patch.578b6d336f28@nixpkgs.nixlore.dev>
In-Reply-To: <204116@nixpkgs.nixlore.dev>
References: <204116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204116/commits/578b6d336f28f48c762d0d90d2db56791ba031df
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 66e6f6f8522001975334b9a27538fc0d8b1adfe4.
---
 pkgs/development/libraries/openldap/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
index 5db0a7c8bfa9..97a84356f818 100644
--- a/pkgs/development/libraries/openldap/default.nix
+++ b/pkgs/development/libraries/openldap/default.nix
@@ -92,8 +92,6 @@ stdenv.mkDerivation rec {
   preCheck = ''
     substituteInPlace tests/scripts/all \
       --replace "/bin/rm" "rm"
-    # fails saying "SASL(-1): generic failure: internal error: failed to init cipher 'rc4'"
-    rm tests/scripts/test076-authid-rewrite
   '';
 
   doCheck = true;
