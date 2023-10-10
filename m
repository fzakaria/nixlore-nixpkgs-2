From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xsel: 2020-05-27 -> 1.2.1, add mainProgram, maintainer
Date: Tue, 10 Oct 2023 14:46:11 +0000
Message-ID: <260215.rc1352685621@nixpkgs.nixlore.dev>
In-Reply-To: <260215.patch.1bc3823e0917@nixpkgs.nixlore.dev>
References: <260215@nixpkgs.nixlore.dev> <260215.patch.1bc3823e0917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260215#discussion_r1352685621
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xsel/default.nix b/pkgs/tools/misc/xsel/default.nix

`pname` should be `xsel` instead of `xsel-unstable` and the `version` should be changed to `unstable-2020-05-27` accordingly.

This has been an oversight in 46420bbaa3f8f79ce7b9ee68e98eba1f7bce2db6 (4 years ago).

```patch
diff --git a/pkgs/tools/misc/xsel/default.nix b/pkgs/tools/misc/xsel/default.nix
index 1db1cd38734b..d2adcfc5ac06 100644
--- a/pkgs/tools/misc/xsel/default.nix
+++ b/pkgs/tools/misc/xsel/default.nix
@@ -1,8 +1,8 @@
 { stdenv, lib, fetchFromGitHub, libX11, autoreconfHook }:
 
 stdenv.mkDerivation {
-  pname = "xsel-unstable";
-  version = "2020-05-27";
+  pname = "xsel";
+  version = "unstable-2020-05-27";
 
   src = fetchFromGitHub {
     owner = "kfish";
```
