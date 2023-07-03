From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fpattern: init at 1.9
Date: Mon, 03 Jul 2023 04:00:12 +0000
Message-ID: <240569.rc1250174419@nixpkgs.nixlore.dev>
In-Reply-To: <240569.rc1249054916@nixpkgs.nixlore.dev>
References: <240569@nixpkgs.nixlore.dev> <240569.rc1249054916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240569#discussion_r1250174419
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fpattern/default.nix b/pkgs/development/libraries/fpattern/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, lib, fetchFromGitHub }:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  version = "1.9";
> +  pname = "fpattern";
> +  outputs = [ "out" "dev" ];

I tried to have `dev` as the only output but kept hitting issues around missing `outputBin` `outputLib` and `outputDoc`. Perhaps you meant just `outputs = [ "out" ];` ? Most of the other derivations in `/libraries/` seemed to include `dev` so I left it in. Happy to remove if you think it's necessary.

```
pkgs/development/libraries on  master [!] 
$ grep -R 'outputs = \[ "out' . | wc -l
568

pkgs/development/libraries on  master [!] 
$ grep -R 'outputs = \[ "out" "dev"' . | wc -l
486
```
