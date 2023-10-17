From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: fix cross compilation to x86_64
Date: Tue, 17 Oct 2023 17:38:37 +0000
Message-ID: <233628.rc1362525444@nixpkgs.nixlore.dev>
In-Reply-To: <233628.patch.9bc04e4eeb71@nixpkgs.nixlore.dev>
References: <233628@nixpkgs.nixlore.dev> <233628.patch.9bc04e4eeb71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233628#discussion_r1362525444
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -121,10 +121,89 @@ rec {
> [...]
>          } // platforms.select final)
>          linux-kernel gcc rustc;
>  
> +      rust = {
> +        # https://doc.rust-lang.org/reference/conditional-compilation.html#target_arch
> +        arch =
> +          /**/ if args ? rust.arch then args.rust.arch
> +          # TODO: deprecate rustc.platform in favour of rust.rustcPlatform after 23.05 is EOL.

Don't we need this code to be leave so `rust.rustcPlatform` will influence `rustc.arch`?
