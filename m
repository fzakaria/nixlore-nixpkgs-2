From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_21: install from distpack archive
Date: Mon, 11 Sep 2023 06:07:57 +0000
Message-ID: <254497.rc1321033701@nixpkgs.nixlore.dev>
In-Reply-To: <254497.patch.f1bdc0ad0a98@nixpkgs.nixlore.dev>
References: <254497@nixpkgs.nixlore.dev> <254497.patch.f1bdc0ad0a98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254497#discussion_r1321033701
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.21.nix b/pkgs/development/compilers/go/1.21.nix
> @@ -116,14 +110,16 @@ stdenv.mkDerivation rec {
>  
>    GOROOT_BOOTSTRAP = if useGccGoBootstrap then goBootstrap else "${goBootstrap}/share/go";
>  
> +  # Note that we use distpack to avoid moving around cross-compiled binaries.
> +  # The paths are slightly different when buildPlatform != hostPlatform and
> +  # distpack handles assembling outputs in the right place, same as the official
> +  # Go binary releases.

```suggestion
  # Go binary releases. https://pkg.go.dev/cmd/distpack
```
