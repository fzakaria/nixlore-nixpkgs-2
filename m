From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tarpaulin: disable aarch64 build
Date: Sat, 14 May 2022 16:38:06 +0000
Message-ID: <173049.rc873050380@nixpkgs.nixlore.dev>
In-Reply-To: <173049.rc873050255@nixpkgs.nixlore.dev>
References: <173049@nixpkgs.nixlore.dev> <173049.rc873050255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173049#discussion_r873050380
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/cargo-tarpaulin/default.nix b/pkgs/development/tools/analysis/cargo-tarpaulin/default.nix
> @@ -26,5 +26,6 @@ rustPlatform.buildRustPackage rec {
>      homepage = "https://github.com/xd009642/tarpaulin";
>      license = with licenses; [ mit /* or */ asl20 ];
>      maintainers = with maintainers; [ hugoreeves ];
> +    platforms = [ "x86_64-linux" "x86_64-darwin" ];

I did not mark this as any x86_64 because officially cargo-tarpaulin only supports x86_64-linux [[1](https://github.com/xd009642/tarpaulin/blob/3a241f57c0efb7b03cc76b73cf32d1c5bd3bbacb/README.md?plain=1#L17)], it will likely not build/run on other x86_64 OSs out of the box.

I'm not sure what other x86_64 OSs people would be using with Nix (BSD?), but either way is fine by me.
