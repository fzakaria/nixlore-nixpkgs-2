From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tarpaulin: disable aarch64 build
Date: Sat, 14 May 2022 16:36:15 +0000
Message-ID: <173049.rc873050255@nixpkgs.nixlore.dev>
In-Reply-To: <173049.patch.ac1fea4ca0c8@nixpkgs.nixlore.dev>
References: <173049@nixpkgs.nixlore.dev> <173049.patch.ac1fea4ca0c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173049#discussion_r873050255
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/cargo-tarpaulin/default.nix b/pkgs/development/tools/analysis/cargo-tarpaulin/default.nix
> @@ -26,5 +26,6 @@ rustPlatform.buildRustPackage rec {
>      homepage = "https://github.com/xd009642/tarpaulin";
>      license = with licenses; [ mit /* or */ asl20 ];
>      maintainers = with maintainers; [ hugoreeves ];
> +    platforms = [ "x86_64-linux" "x86_64-darwin" ];

Sounds good, what about this one (Does not really make a big difference).

```suggestion
    platforms = lib.platforms.x86_64;
```
