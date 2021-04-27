From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastd: fix build on aarch64
Date: Tue, 27 Apr 2021 19:43:55 +0000
Message-ID: <120859.rc621547383@nixpkgs.nixlore.dev>
In-Reply-To: <120859.patch.f2a5083dc7f9@nixpkgs.nixlore.dev>
References: <120859@nixpkgs.nixlore.dev> <120859.patch.f2a5083dc7f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120859#discussion_r621547383
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/fastd/default.nix b/pkgs/tools/networking/fastd/default.nix
> @@ -12,8 +23,27 @@ stdenv.mkDerivation rec {
> [...]
> +    libcap
> +    libsodium
> +    libuecc
> +    openssl
> +  ];
> +
> +  # some options are only available on x86
> +  mesonFlags = lib.optionals (!stdenv.isx86_64 && !stdenv.isi686) [

```suggestion
  mesonFlags = lib.optionals (!stdenv.isx86) [
```
