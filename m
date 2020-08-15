From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.asyncpg: add patch for CVE-2020-17446
Date: Sat, 15 Aug 2020 18:31:01 +0000
Message-ID: <95518.patch.24e7620cb5a8@nixpkgs.nixlore.dev>
In-Reply-To: <95518@nixpkgs.nixlore.dev>
References: <95518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95518/commits/24e7620cb5a873a6c335586c4de394c9446c8ac1
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asyncpg/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/asyncpg/default.nix b/pkgs/development/python-modules/asyncpg/default.nix
index 14e5b56cb0cf..0aea3056285d 100644
--- a/pkgs/development/python-modules/asyncpg/default.nix
+++ b/pkgs/development/python-modules/asyncpg/default.nix
@@ -11,6 +11,14 @@ buildPythonPackage rec {
     sha256 = "1c4mcjrdbvvq5crrfc3b9m221qb6pxp55yynijihgfnvvndz2jrr";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2020-17446.patch";
+      url = "https://github.com/MagicStack/asyncpg/commit/69bcdf5bf7696b98ee708be5408fd7d854e910d0.patch";
+      sha256 = "0br5bfzrlhwq7kqmnlgnjlizyyaq31mvgw77p3lwhxn5r0wkpnaj";
+    })
+  ];
+
   checkInputs = [
     uvloop
     postgresql
