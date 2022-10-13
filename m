From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dovecot_fts_xapian: 1.5.5 -> master
Date: Thu, 13 Oct 2022 20:41:22 +0000
Message-ID: <195858.patch.64ee438b9166@nixpkgs.nixlore.dev>
In-Reply-To: <195858@nixpkgs.nixlore.dev>
References: <195858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195858/commits/64ee438b916645860f708e7841079d033d786e9e
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/grosjo/fts-xapian/issues/123
---
 pkgs/servers/mail/dovecot/plugins/fts_xapian/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/mail/dovecot/plugins/fts_xapian/default.nix b/pkgs/servers/mail/dovecot/plugins/fts_xapian/default.nix
index 2f3a4d807d2f..4fcdfa319737 100644
--- a/pkgs/servers/mail/dovecot/plugins/fts_xapian/default.nix
+++ b/pkgs/servers/mail/dovecot/plugins/fts_xapian/default.nix
@@ -1,13 +1,13 @@
 { lib, stdenv, fetchFromGitHub, autoconf, automake, sqlite, pkg-config, dovecot, libtool, xapian, icu64 }:
 stdenv.mkDerivation rec {
   pname = "dovecot-fts-xapian";
-  version = "1.5.5";
+  version = "1.5.5+unstable=2022-05-02";
 
   src = fetchFromGitHub {
     owner = "grosjo";
     repo = "fts-xapian";
-    rev = version;
-    sha256 = "sha256-KAZno4N/4dFH3QHFTs0wkY4PtGF+j4ZEjZzn9ljCjrM=";
+    rev = "438b4e474ee26fa4606c0b06f8eb69f1cd6e0f55";
+    sha256 = "sha256-75pXWBIFRXsiBjUMmsJJmc+HJdalAGWn1pan9Kjq/8c=";
   };
 
   buildInputs = [ dovecot xapian icu64 sqlite ];
