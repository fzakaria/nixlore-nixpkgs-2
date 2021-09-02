From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] import-cargo-lock: take into account tag and branch in the url
Date: Thu, 02 Sep 2021 01:51:25 +0000
Message-ID: <136434.patch.6dfeb94e2df9@nixpkgs.nixlore.dev>
In-Reply-To: <136434@nixpkgs.nixlore.dev>
References: <136434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136434/commits/6dfeb94e2df978106f2fc7cd5add5e5cdf237a67
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can now process urls like
git+https://github.com/qdequele/assert-json-diff?branch=master#9012a0c8866d0f2db0ef9a6242e4a19d1e8c67e4
or
git+https://github.com/Kerollmops/heed?tag=v0.12.1#fc017cf3394af737f92fd71e16f0499a78b79d65
---
 pkgs/build-support/rust/import-cargo-lock.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
index 4ac218df3221..43d24e2c90a4 100644
--- a/pkgs/build-support/rust/import-cargo-lock.nix
+++ b/pkgs/build-support/rust/import-cargo-lock.nix
@@ -12,13 +12,15 @@ let
   # Parse a git source into different components.
   parseGit = src:
     let
-      parts = builtins.match ''git\+([^?]+)(\?rev=(.*))?#(.*)?'' src;
-      rev = builtins.elemAt parts 2;
+      parts = builtins.match ''git\+([^?]+)(\?(rev|tag|branch)=(.*))?#(.*)?'' src;
+      rev =
+        if builtins.elemAt parts 2 == "rev" then
+          builtins.elemAt parts 3 else null;
     in
     if parts == null then null
     else {
       url = builtins.elemAt parts 0;
-      sha = builtins.elemAt parts 3;
+      sha = builtins.elemAt parts 4;
     } // lib.optionalAttrs (rev != null) { inherit rev; };
 
   packages = (builtins.fromTOML (builtins.readFile lockFile)).package;
