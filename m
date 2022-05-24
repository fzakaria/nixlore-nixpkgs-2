From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: switch default from gcc10 to gcc11
Date: Tue, 24 May 2022 15:07:34 +0000
Message-ID: <174282.rc880637102@nixpkgs.nixlore.dev>
In-Reply-To: <174282.patch.00a0eeb2cb9f@nixpkgs.nixlore.dev>
References: <174282@nixpkgs.nixlore.dev> <174282.patch.00a0eeb2cb9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174282#discussion_r880637102
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12500,10 +12500,8 @@ with pkgs;
>    inherit (let
>        num =
>          if (with stdenv.targetPlatform; isVc4 || libc == "relibc") then 6
> -        else if (stdenv.targetPlatform.isAarch64 && stdenv.isDarwin) then 11
> -        else if (stdenv.targetPlatform.isx86_64 || stdenv.targetPlatform.isRiscV) then 11
> -        else if stdenv.targetPlatform.isAarch64 then 9
> -        else 10;
> +        else if (stdenv.targetPlatform.isAarch64 && stdenv.isLinux) then 9

Unresolved @vcunat, aarch64 (linux) is kept pinned on gcc9; will leave as draft for others to test.
