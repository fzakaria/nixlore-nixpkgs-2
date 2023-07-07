From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: disable documentation on risc-v
Date: Fri, 07 Jul 2023 21:38:54 +0000
Message-ID: <242019.rc1256507521@nixpkgs.nixlore.dev>
In-Reply-To: <242019.patch.95c77f3af9b8@nixpkgs.nixlore.dev>
References: <242019@nixpkgs.nixlore.dev> <242019.patch.95c77f3af9b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242019#discussion_r1256507521
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
> @@ -50,7 +50,11 @@ in
>  , util-linuxMinimal
>  , xz
>  
> -, enableDocumentation ? !atLeast24 || stdenv.hostPlatform == stdenv.buildPlatform
> +, enableDocumentation ? !atLeast24 || (
> +    (stdenv.hostPlatform == stdenv.buildPlatform) &&
> +    # mdbook errors out on risc-v
> +    !stdenv.buildPlatform.isRiscV

This could get forgotten about and be left here long after the need for it has gone away. It might be better to change `mdbook` to exclude RiscV as a platform and then tryEval `mdbook` here. The restriction is then much more likely to be removed in a timely way after `mdbook` is fixed.
