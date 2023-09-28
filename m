From: "fwam" <fwam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vencord: 1.4.7 -> 1.5.3
Date: Thu, 28 Sep 2023 11:43:37 +0000
Message-ID: <257701.rc1339996018@nixpkgs.nixlore.dev>
In-Reply-To: <257701.rc1339962466@nixpkgs.nixlore.dev>
References: <257701@nixpkgs.nixlore.dev> <257701.rc1339962466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257701#discussion_r1339996018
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

> Could you try regenerating it using `npm install --legacy-peer-deps -f`? That's what @FlafyDev and I have been doing IIRC

ah, my bad, `--legacy-peer-deps` was used, too. didn't use `-f` tho

didn't change anything tho, checksums are the same
