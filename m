From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] strace: assert isLinux to avoid eval error on darwin (#114974)
Date: Tue, 27 Apr 2021 13:38:28 +0000
Message-ID: <120864.patch.c83e0c902a91@nixpkgs.nixlore.dev>
In-Reply-To: <120864@nixpkgs.nixlore.dev>
References: <120864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120864/commits/c83e0c902a910a848eadf266d46233de5e08ebd1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libunwind.supportsHost is not available on darwin because it uses a different libunwind package (https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/apple-source-releases/default.nix#L270) and changing the stdenv is a big overkill.

(cherry picked from commit 1d2e7637b60d113d410fce7f8901d7010b8e1a91)
---
 pkgs/development/tools/misc/strace/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/misc/strace/default.nix b/pkgs/development/tools/misc/strace/default.nix
index 285582ea89d7..e765cde80d4c 100644
--- a/pkgs/development/tools/misc/strace/default.nix
+++ b/pkgs/development/tools/misc/strace/default.nix
@@ -1,5 +1,9 @@
 { stdenv, fetchurl, perl, libunwind, buildPackages }:
 
+# libunwind does not have the supportsHost attribute on darwin, thus
+# when this package is evaluated it causes an evaluation error
+assert stdenv.isLinux;
+
 stdenv.mkDerivation rec {
   pname = "strace";
   version = "5.11";
