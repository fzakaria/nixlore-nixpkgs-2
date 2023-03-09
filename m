From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Thu, 09 Mar 2023 11:28:25 +0000
Message-ID: <209870.rc1130858845@nixpkgs.nixlore.dev>
In-Reply-To: <209870.rc1130619860@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.rc1130619860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1130858845
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -292,6 +304,79 @@ in
> [...]
> +      overrides = final: prev: {
> +        inherit (prevStage) ccWrapperStdenv coreutils gnugrep gettext bison texinfo zlib gnum4 perl;
> +        patchelf = bootstrapTools;
> +        ${localSystem.libc} = getLibc prevStage;
> +        gmp      = prev.gmp.override { cxx = false; };
> +        gcc-unwrapped =
> +          (prev.gcc-unwrapped.override (commonGccOverrides // {
> +            enablePlugin = false;

67e8c6c1e7337d433c3991ae98fe4a2f109acb8e
