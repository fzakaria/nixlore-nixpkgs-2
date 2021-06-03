From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tzdata: add licenses
Date: Thu, 03 Jun 2021 01:30:18 +0000
Message-ID: <125440.patch.99b4d189e2d5@nixpkgs.nixlore.dev>
In-Reply-To: <125440@nixpkgs.nixlore.dev>
References: <125440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125440/commits/99b4d189e2d58e32984e42de75651d2b24f49abc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/eggert/tz/blob/main/LICENSE
---
 pkgs/data/misc/tzdata/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/data/misc/tzdata/default.nix b/pkgs/data/misc/tzdata/default.nix
index 01500b96682c..aa3d9e787b68 100644
--- a/pkgs/data/misc/tzdata/default.nix
+++ b/pkgs/data/misc/tzdata/default.nix
@@ -68,6 +68,10 @@ stdenv.mkDerivation rec {
     homepage = "http://www.iana.org/time-zones";
     description = "Database of current and historical time zones";
     changelog = "https://github.com/eggert/tz/blob/${version}/NEWS";
+    license = with licenses; [
+      bsd3 # tzcode
+      publicDomain # tzdata
+    ];
     platforms = platforms.all;
     maintainers = with maintainers; [ fpletz ];
   };
