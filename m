From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] manifest-tool: add static binary support
Date: Mon, 23 Jan 2023 08:26:29 +0000
Message-ID: <212227.patch.2c5768fe8fbe@nixpkgs.nixlore.dev>
In-Reply-To: <212227@nixpkgs.nixlore.dev>
References: <212227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212227/commits/2c5768fe8fbed772548f63165ee58f7bd94dbfce
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/manifest-tool/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tools/manifest-tool/default.nix b/pkgs/development/tools/manifest-tool/default.nix
index 21e7f35ab6db..6282619535b9 100644
--- a/pkgs/development/tools/manifest-tool/default.nix
+++ b/pkgs/development/tools/manifest-tool/default.nix
@@ -33,6 +33,11 @@ buildGoModule rec {
     ldflags="-X main.gitCommit=$(cat .git-revision)"
   '';
 
+  CGO_ENABLED = if stdenv.hostPlatform.isStatic then "0" else "1";
+  GO_EXTLINK_ENABLED = if stdenv.hostPlatform.isStatic then "0" else "1";
+  ldflags = lib.optionals stdenv.hostPlatform.isStatic [ "-w" "-extldflags" "-static" ];
+  tags = lib.optionals stdenv.hostPlatform.isStatic [ "netgo" ];
+
   passthru.tests.version = testers.testVersion {
     package = manifest-tool;
   };
