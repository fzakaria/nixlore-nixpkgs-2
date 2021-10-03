From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3.pkgs.sqlalchemy-continuum: mark as broken for sqlalchemy 1.4
Date: Sun, 03 Oct 2021 15:21:29 +0000
Message-ID: <140388.patch.b656a772c53f@nixpkgs.nixlore.dev>
In-Reply-To: <140388@nixpkgs.nixlore.dev>
References: <140388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140388/commits/b656a772c53fa6e9eb14f0dd2880a57f4208fc36
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

keep it for ihatemoney
---
 .../development/python-modules/sqlalchemy-continuum/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/sqlalchemy-continuum/default.nix b/pkgs/development/python-modules/sqlalchemy-continuum/default.nix
index 33b408240fc6..944a2cf08e09 100644
--- a/pkgs/development/python-modules/sqlalchemy-continuum/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy-continuum/default.nix
@@ -41,5 +41,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/kvesteri/sqlalchemy-continuum/";
     description = "Versioning and auditing extension for SQLAlchemy";
     license = licenses.bsd3;
+    # https://github.com/kvesteri/sqlalchemy-continuum/issues/255
+    broken = lib.versionAtLeast sqlalchemy.version "1.4";
   };
 }
