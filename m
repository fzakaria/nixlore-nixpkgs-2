From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] borgbackup: only include pyfuse3 when not on darwin
Date: Wed, 14 Jul 2021 12:41:41 +0000
Message-ID: <130171.patch.090638e14ea9@nixpkgs.nixlore.dev>
In-Reply-To: <130171@nixpkgs.nixlore.dev>
References: <130171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130171/commits/090638e14ea9c759728d23d5bf2fba97cd3a51f8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It includes the fuse package which does not eval on darwin.
---
 pkgs/tools/backup/borgbackup/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/backup/borgbackup/default.nix b/pkgs/tools/backup/borgbackup/default.nix
index ad78dcacd78d..ce7887ff0fb8 100644
--- a/pkgs/tools/backup/borgbackup/default.nix
+++ b/pkgs/tools/backup/borgbackup/default.nix
@@ -46,6 +46,7 @@ python3.pkgs.buildPythonApplication rec {
     cython
     llfuse
     packaging
+  ] ++ lib.optionals (!stdenv.isDarwin) [
     pyfuse3
   ];
 
