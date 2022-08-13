From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fix pkgsMusl.rustc
Date: Sat, 13 Aug 2022 13:16:21 +0000
Message-ID: <186443.rc945147736@nixpkgs.nixlore.dev>
In-Reply-To: <186443.rc945146843@nixpkgs.nixlore.dev>
References: <186443@nixpkgs.nixlore.dev> <186443.rc945146843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186443#discussion_r945147736
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
> @@ -75,11 +75,8 @@ in {
>            ${lib.optionalString (stdenv.buildPlatform.config != stdenv.hostPlatform.config) ''
>              [target."${shortTarget}"]
>              "linker" = "${ccForHost}"
> -            ${# https://github.com/rust-lang/rust/issues/46651#issuecomment-433611633
> -            lib.optionalString (stdenv.hostPlatform.isMusl && stdenv.hostPlatform.isAarch64) ''
> -              "rustflags" = [ "-C", "target-feature=+crt-static", "-C", "link-arg=-lgcc" ]
> -            ''}

Maybe because https://github.com/rust-lang/compiler-builtins/pull/377 was merged?
