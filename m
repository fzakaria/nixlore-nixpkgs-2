From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chruby-fish: init at 0.8.2
Date: Mon, 28 Sep 2020 12:17:40 +0000
Message-ID: <94345.c699970508@nixpkgs.nixlore.dev>
In-Reply-To: <94345@nixpkgs.nixlore.dev>
References: <94345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94345#issuecomment-699970508
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/development/tools/misc/chruby-fish/default.nix b/pkgs/development/tools/misc/chruby-fish/default.nix
index b8acc475204..8e552b4a9a5 100644
--- a/pkgs/development/tools/misc/chruby-fish/default.nix
+++ b/pkgs/development/tools/misc/chruby-fish/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub }:
+{ stdenv, lib, fetchFromGitHub, chruby }:

 stdenv.mkDerivation rec {
   pname = "chruby-fish";
@@ -12,6 +12,11 @@ stdenv.mkDerivation rec {
     sha256 = "15q0ywsn9pcypbpvlq0wb41x4igxm9bsvhg9a05dqw1n437qjhyb";
   };

+  postInstall = ''
+    sed -i -e '1cset CHRUBY_ROOT ${chruby}' $out/share/chruby/auto.fish
+    sed -i -e '1cset CHRUBY_ROOT ${chruby}' $out/share/chruby/chruby.fish
+  '';
+
   installFlags = [ "PREFIX=$(out)" ];

   meta = {

```

I can't edit your PR, so here's a patch)
