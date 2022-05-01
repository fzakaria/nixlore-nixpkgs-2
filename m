From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: use gcc11 for riscv
Date: Sun, 01 May 2022 04:29:34 +0000
Message-ID: <170991.rc862421502@nixpkgs.nixlore.dev>
In-Reply-To: <170991.rc862421120@nixpkgs.nixlore.dev>
References: <170991@nixpkgs.nixlore.dev> <170991.rc862421120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170991#discussion_r862421502
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12419,7 +12419,7 @@ with pkgs;
>        num =
>          if (with stdenv.targetPlatform; isVc4 || libc == "relibc") then 6
>          else if (stdenv.targetPlatform.isAarch64 && stdenv.isDarwin) then 11
> -        else if (stdenv.targetPlatform.isx86_64) then 11
> +        else if (stdenv.targetPlatform.isx86_64 || stdenv.targetPlatform.isRiscV) then 11
>          else if stdenv.targetPlatform.isAarch64 then 9
>          else 10;

I think what is meant is that most target platforms are already using 11, with this change.
