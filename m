From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminus_font: reliably generate fontdir
Date: Sun, 23 Apr 2023 10:34:02 +0000
Message-ID: <227769.patch.78e4a5a474b6@nixpkgs.nixlore.dev>
In-Reply-To: <227769@nixpkgs.nixlore.dev>
References: <227769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227769/commits/78e4a5a474b639eacdda7dd21e75d7f197e77c78
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fonts.dir` and `fonts.scale` are created by `make fontdir` by running
`mkfontscale` and `mkfontdir` for the output directory, which means the
`install` targets must have completed first. This is not known to `make`,
though, so we need to disable paralellism to make sure the jobs are
executed sequentially.
---
 pkgs/data/fonts/terminus-font/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/data/fonts/terminus-font/default.nix b/pkgs/data/fonts/terminus-font/default.nix
index cbda0cc100c3..5b405c12405f 100644
--- a/pkgs/data/fonts/terminus-font/default.nix
+++ b/pkgs/data/fonts/terminus-font/default.nix
@@ -24,6 +24,9 @@ stdenv.mkDerivation rec {
   '';
 
   installTargets = [ "install" "install-otb" "fontdir" ];
+  # fontdir depends on the previous two targets, but this is not known
+  # to make, so we need to disable parallelism:
+  enableParallelInstalling = false;
 
   meta = with lib; {
     description = "A clean fixed width font";
