From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitlab: 13.6.0 -> 13.6.1
Date: Tue, 24 Nov 2020 12:11:30 +0000
Message-ID: <104689.c732933035@nixpkgs.nixlore.dev>
In-Reply-To: <104689@nixpkgs.nixlore.dev>
References: <104689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104689#issuecomment-732933035
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full patch from our config repo:

```patch
diff --git a/4pkgs/gitlab/gitaly/default.nix b/4pkgs/gitlab/gitaly/default.nix
index 309e9900..48271faa 100644
--- a/4pkgs/gitlab/gitaly/default.nix
+++ b/4pkgs/gitlab/gitaly/default.nix
@@ -1,5 +1,7 @@
-{ stdenv, fetchFromGitLab, fetchFromGitHub, buildGoPackage, ruby,
-  bundlerEnv, pkgconfig, libgit2_0_27 }:
+{ stdenv, fetchFromGitLab, fetchFromGitHub, buildGoPackage, ruby
+, bundlerEnv, pkgconfig
+# libgit2 + dependencies
+, libgit2, openssl, zlib, pcre, http-parser }:

 let
   rubyEnv = bundlerEnv rec {
@@ -30,13 +32,14 @@ in buildGoPackage rec {
   };

   goPackagePath = "gitlab.com/gitlab-org/gitaly";
+  GOFLAGS = "-tags=static,system_libgit2";

   passthru = {
     inherit rubyEnv;
   };

   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ rubyEnv.wrappedRuby libgit2_0_27 ];
+  buildInputs = [ rubyEnv.wrappedRuby libgit2 openssl zlib pcre http-parser ];
   goDeps = ./deps.nix;
   preBuild = "rm -rf go/src/gitlab.com/gitlab-org/labkit/vendor";

```
