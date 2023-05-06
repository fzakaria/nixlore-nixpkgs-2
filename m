From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy-sh: build node dependencies with nodejs_18
Date: Sat, 06 May 2023 14:07:24 +0000
Message-ID: <230188.rc1186702452@nixpkgs.nixlore.dev>
In-Reply-To: <230188.rc1186694941@nixpkgs.nixlore.dev>
References: <230188@nixpkgs.nixlore.dev> <230188.rc1186694941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230188#discussion_r1186702452
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ntfy-sh/default.nix b/pkgs/tools/misc/ntfy-sh/default.nix
> @@ -6,7 +6,9 @@ let
>    nodeDependencies = (import ./node-composition.nix {
>      inherit pkgs nodejs;
>      inherit (stdenv.hostPlatform) system;
> -  }).nodeDependencies;
> +  }).nodeDependencies.override {
> +    buildInputs = with pkgs; [ pkgconfig pixman cairo pango ];

> `pkgconfig` does exist, and `pkg-config` is just an alias for it

It's actually the opposite. The OfBorg `ofborg-eval-package-list-no-aliases` check is supposed to be catching these but it only seems to work when the alias is a package arg, not when you try to fish it out of `pkgs`
