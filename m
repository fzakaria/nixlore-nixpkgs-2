From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] octave: inherit python in passthru
Date: Thu, 10 Dec 2020 19:38:28 +0000
Message-ID: <106586.patch.58b27b5ffec8@nixpkgs.nixlore.dev>
In-Reply-To: <106586@nixpkgs.nixlore.dev>
References: <106586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106586/commits/58b27b5ffec84b5da8bcbf67ae4e0d53c34a6ee6
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For in case one day python will be overridden, we'll know which python
to use.
---
 pkgs/development/interpreters/octave/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
index 6cc70fad247a..7fd66dc42751 100644
--- a/pkgs/development/interpreters/octave/default.nix
+++ b/pkgs/development/interpreters/octave/default.nix
@@ -192,6 +192,7 @@ in mkDerivation rec {
     qrupdate = qrupdate';
     arpack = arpack';
     suitesparse = suitesparse';
+    inherit python;
   };
 
   meta = {
