From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrangler: autopatchelf bundled binaries
Date: Thu, 22 Jun 2023 08:30:09 +0000
Message-ID: <238886.rc1238188396@nixpkgs.nixlore.dev>
In-Reply-To: <238886.rc1238138751@nixpkgs.nixlore.dev>
References: <238886@nixpkgs.nixlore.dev> <238886.rc1238138751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238886#discussion_r1238188396
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
> @@ -597,6 +597,11 @@ final: prev: {
>  
>    wrangler = prev.wrangler.override (oldAttrs: {
>      meta = oldAttrs.meta // { broken = before "16.13"; };
> +    buildInputs = with pkgs.llvmPackages; [ libraries.libcxx libunwind ] ++ lib.optional stdenv.isLinux pkgs.autoPatchelfHook;

I'd like to make it more intuitive that `libunwind` here means `pkgs.llvmPackages.libunwind`, not `pkgs.libunwind`. I think this will be necessary when there's a global `with pkgs;` (so that `libunwind` is evaluable), but definitely not here.
