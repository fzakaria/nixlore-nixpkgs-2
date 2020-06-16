From: "Daniel Duan" <daniel@duan.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tre-command: 0.2.3 -> 0.3.1
Date: Tue, 16 Jun 2020 04:32:43 +0000
Message-ID: <90576.patch.72d867a12052@nixpkgs.nixlore.dev>
In-Reply-To: <90576@nixpkgs.nixlore.dev>
References: <90576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90576/commits/72d867a120523c9a2a72d524357a06652deed465
X-GitHub-Login: dduan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, change `pname` to match the actual desired name. Avoid name
conflict with the other (older) package named `tre`.
---
 pkgs/tools/system/tre-command/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/system/tre-command/default.nix b/pkgs/tools/system/tre-command/default.nix
index bc0fa7ea988d..b420126a95e6 100644
--- a/pkgs/tools/system/tre-command/default.nix
+++ b/pkgs/tools/system/tre-command/default.nix
@@ -1,17 +1,17 @@
 { rustPlatform, fetchFromGitHub, stdenv }:
 
 rustPlatform.buildRustPackage rec {
-  pname = "tre";
-  version = "0.2.3";
+  pname = "tre-command";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "dduan";
     repo = "tre";
     rev = "v${version}";
-    sha256 = "1fazw2wn738iknbv54gv7qll7d4q2gy9bq1s3f3cv21cdv6bqral";
+    sha256 = "1fm3fszy7fd0dgf5dwm35nb0ym0waw92iyx128lr2vlbyzln6ija";
   };
 
-  cargoSha256 = "16bvnwgjf3kj99d77j1pkldbasxfwy55sj9sv9vf2z6llfmzfabd";
+  cargoSha256 = "0sk4dn5rrqhkaxm76y1d7rsjsw6pdjdhb2xv7qqrlivfk6y5k31x";
 
   meta = with stdenv.lib; {
     description = "Tree command, improved";
