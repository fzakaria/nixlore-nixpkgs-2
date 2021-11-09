From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkml: bump to unreleased version for test suite fix
Date: Tue, 09 Nov 2021 15:43:13 +0000
Message-ID: <145071.c964273107@nixpkgs.nixlore.dev>
In-Reply-To: <145071@nixpkgs.nixlore.dev>
References: <145071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145071#issuecomment-964273107
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following fixes the darwin build
```diff
diff --git a/pkgs/development/libraries/libkml/default.nix b/pkgs/development/libraries/libkml/default.nix
index 8d04356769e..2ef1b13dc72 100644
--- a/pkgs/development/libraries/libkml/default.nix
+++ b/pkgs/development/libraries/libkml/default.nix
@@ -40,6 +40,8 @@ stdenv.mkDerivation rec {
     minizip
   ];
 
+  LDFLAGS = lib.optional stdenv.isDarwin "-lz";
+
   preCheck = ''
     export LD_LIBRARY_PATH=$PWD/lib
   '';
```
I suspect it would be needed to be set unconditionally, for it to not fail at runtime on Linux. Unfortunately we don't have a package to test that against.
