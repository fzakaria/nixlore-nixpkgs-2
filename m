From: "fwam" <fwam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vencord: 1.4.7 -> 1.5.3
Date: Thu, 28 Sep 2023 11:21:30 +0000
Message-ID: <257701.rc1339968752@nixpkgs.nixlore.dev>
In-Reply-To: <257701.rc1339962466@nixpkgs.nixlore.dev>
References: <257701@nixpkgs.nixlore.dev> <257701.rc1339962466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257701#discussion_r1339968752
X-GitHub-Login: fwam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vencord/default.nix b/pkgs/misc/vencord/default.nix
> @@ -36,13 +36,15 @@ buildNpmPackage rec {
>    # Supresses an error about esbuild's version.
>    npmRebuildFlags = [ "|| true" ];
>  
> -  npmDepsHash = "sha256-GoVVOLg20oi0MJGLqevpiqHDM/7yaRJSQnM/tt+AkQ8=";
> +  makeCacheWritable = true;

```
npm ERR! code EACCES
npm ERR! syscall mkdir
npm ERR! path /nix/store/qlps29dh4gavnccma4k8sa61jhqq36py-vencord-1.5.3-npm-deps/_cacache/tmp
npm ERR! errno -13
npm ERR! 
npm ERR! Your cache folder contains root-owned files, due to a bug in
npm ERR! previous versions of npm which has since been addressed.
npm ERR! 
npm ERR! To permanently fix this problem, please run:
npm ERR!   sudo chown -R 1000:100 "/nix/store/qlps29dh4gavnccma4k8sa61jhqq36py-vencord-1.5.3-npm-deps"
```
