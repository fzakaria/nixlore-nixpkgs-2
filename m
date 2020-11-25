From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: fix darwin -> linux cross compilation
Date: Wed, 25 Nov 2020 16:24:58 +0000
Message-ID: <103517.rc530498398@nixpkgs.nixlore.dev>
In-Reply-To: <103517.rc528306890@nixpkgs.nixlore.dev>
References: <103517@nixpkgs.nixlore.dev> <103517.rc528306890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103517#discussion_r530498398
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
> @@ -206,6 +206,8 @@ stdenv.mkDerivation ({
>  
>  
>    '' + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
> +    unset NIX_COREFOUNDATION_RPATH

Yeah, that's fair. It looks like it's getting set here: https://github.com/NixOS/nixpkgs/blob/dbedb52ff8f200e83dd76d47ddc50c9ff869b3e3/pkgs/stdenv/darwin/default.nix#L464-L467

But that gets deep enough into the weeds of stdenv and cross infrastructure that I'm not sure how best to fix it. If possible, it would probably be better to do the target check in nix (as opposed to in bash) so we don't cause rebuilds for non-cross packages.
