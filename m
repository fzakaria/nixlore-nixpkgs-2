From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corrosion: fix darwin build
Date: Tue, 23 Nov 2021 12:47:00 +0000
Message-ID: <147120.rc755089421@nixpkgs.nixlore.dev>
In-Reply-To: <147120.patch.938989c52384@nixpkgs.nixlore.dev>
References: <147120@nixpkgs.nixlore.dev> <147120.patch.938989c52384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147120#discussion_r755089421
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/corrosion/default.nix b/pkgs/development/tools/build-managers/corrosion/default.nix
> @@ -30,6 +31,8 @@ stdenv.mkDerivation rec {
>      sha256 = "1fsq8zzzq28fj2fh92wmg8kmdj4y10mcpdmlgxsygy5lbh4xs13f";
>    };
>  
> +  buildInputs = [] ++ lib.optional stdenv.isDarwin libiconv;

```suggestion
  buildInputs = lib.optional stdenv.isDarwin libiconv;
```
