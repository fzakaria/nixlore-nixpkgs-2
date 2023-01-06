From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.htop: fix build
Date: Fri, 06 Jan 2023 12:02:19 +0000
Message-ID: <209111.rc1063383836@nixpkgs.nixlore.dev>
In-Reply-To: <209111.rc1062000770@nixpkgs.nixlore.dev>
References: <209111@nixpkgs.nixlore.dev> <209111.rc1062000770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209111#discussion_r1063383836
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/htop/default.nix b/pkgs/tools/system/htop/default.nix
> @@ -33,8 +34,7 @@ stdenv.mkDerivation rec {
>    postFixup =
>      let
>        optionalPatch = pred: so: lib.optionalString pred "patchelf --add-needed ${so} $out/bin/htop";
> -    in
> -    ''
> +    in lib.optionalString (!stdenv.hostPlatform.isStatic) ''

I think this code is correct as is. Note that there are two layers of conditionals.

Outer one, which says that `patchelf` only applies to dynamic systems.
Inner one, embedded into `optionalPatch` that says that you patch only library you built.

Honestly, I don't understand why `patchelf` is needed in first place, but that it exercise for another day. Point is that my patch is not making things worse.
