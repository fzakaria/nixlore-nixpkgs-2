From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: use clang 7 for versions older than 1.6.9
Date: Mon, 14 Feb 2022 13:29:06 +0000
Message-ID: <159969.c1039089209@nixpkgs.nixlore.dev>
In-Reply-To: <159969@nixpkgs.nixlore.dev>
References: <159969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159969#issuecomment-1039089209
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After opening this I went to look at the reason that the boost builds failed, and was unable to replicate the failure. (on 37853aa5d7cb41657d6c548e1b650281bb3b0310)
```
❯ git diff | cat
diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index 6358df1a555..69c2a90d1a7 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -31,9 +31,6 @@ assert enableShared || enableStatic;
 assert enablePython -> stdenv.hostPlatform == stdenv.buildPlatform;
 assert enableNumpy -> enablePython;

-# Boost <1.69 can't be build with clang >8, because pth was removed
-assert with lib; ((toolset == "clang" && !(versionOlder stdenv.cc.version "8.0.0")) -> !(versionOlder version "1.69"));
-
 with lib;
 let

❯ nix-instantiate --eval --expr '(import ./. { system = "x86_64-darwin"; }).stdenv.cc.version'
"11.1.0"
❯ nix-build -A boost159 -A boost160 -A boost165 -A boost166 -A boost168 --argstr system x86_64-darwin --keep-going
/nix/store/r6lmli0iqm80rffn6syarqvq5fcpg57k-boost-1.59.0
/nix/store/rx27fkjjbzjzjii4h1gimg89yc2rhwij-boost-1.60.0
/nix/store/bv5jwgyb47hzgs15y3vsxsqypzyaj93m-boost-1.65.1
/nix/store/mwlwnch7pvijwgp8b5zmd8wn1vy60aza-boost-1.66.0
/nix/store/s0zcjp78m6d7r5l39z74maf60cz3kkp6-boost-1.68.0
```
