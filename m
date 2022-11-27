From: "Alex Crawford" <nixos/nixpkgs@code.acrawford.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-signal: fix v11 migration for SQLite
Date: Sun, 27 Nov 2022 22:17:37 +0000
Message-ID: <203359.patch.9e3302d89733@nixpkgs.nixlore.dev>
In-Reply-To: <203359@nixpkgs.nixlore.dev>
References: <203359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203359/commits/9e3302d897339c7e6595d8742926fef81804030a
X-GitHub-Login: crawford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to upgrade from v0.3.0 to v0.4.1, the following error
occurs:

    sqlite3.OperationalError: unrecognized token: ":"

This is because the migration script was not written in ANSI SQL and
made use of the double-colon syntax for type casting (supported by
PostgreSQL and CockroachDB, but not SQLite).

This patch comes from the upstream repository and should be included
in the next release of mautrix-signal, so it seems likely that this
can be reverted when the package version is bumped.
---
 pkgs/servers/mautrix-signal/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/mautrix-signal/default.nix b/pkgs/servers/mautrix-signal/default.nix
index 5322947642cd..e73492107845 100644
--- a/pkgs/servers/mautrix-signal/default.nix
+++ b/pkgs/servers/mautrix-signal/default.nix
@@ -1,4 +1,4 @@
-{ lib, python3, fetchFromGitHub }:
+{ lib, python3, fetchFromGitHub, fetchpatch }:
 
 python3.pkgs.buildPythonPackage rec {
   pname = "mautrix-signal";
@@ -37,6 +37,14 @@ python3.pkgs.buildPythonPackage rec {
       --replace "mautrix>=0.16.0,<0.17" "mautrix>=0.16.0"
   '';
 
+  patches = [
+    (fetchpatch {
+      name = "fix-v11-upgrade.patch";
+      url = "https://github.com/mautrix/signal/commit/4839e2afbef6179f4e0b494298086ac802ff912c.patch";
+      sha256 = "sha256-rnIFRCegNGbE383hodOdXc92PXhzbcaSN4PN5zK46Ds=";
+    })
+  ];
+
   postInstall = ''
     mkdir -p $out/bin
 
