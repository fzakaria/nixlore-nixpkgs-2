From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] gnugrep: 3.7 -> 3.11
Date: Mon, 05 Jun 2023 14:52:42 +0000
Message-ID: <228714.c1576951949@nixpkgs.nixlore.dev>
In-Reply-To: <228714@nixpkgs.nixlore.dev>
References: <228714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228714#issuecomment-1576951949
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can anyone with Rosetta test this patch?
> 
> ```diff
> diff --git a/pkgs/tools/text/gnugrep/default.nix b/pkgs/tools/text/gnugrep/default.nix
> index 75c6f695073..2494ed1e49b 100644
> --- a/pkgs/tools/text/gnugrep/default.nix
> +++ b/pkgs/tools/text/gnugrep/default.nix
> @@ -17,7 +17,8 @@ stdenv.mkDerivation {
>    };
> 
>    # Some gnulib tests fail on Musl: https://github.com/NixOS/nixpkgs/pull/228714
> -  postPatch = if stdenv.hostPlatform.isMusl then ''
> +  # They also seem to fail on Rosetta: https://github.com/NixOS/nixpkgs/pull/228714#issuecomment-1574300624
> +  postPatch = if stdenv.hostPlatform.isMusl || stdenv.hostPlatform.system == "x86_64-darwin" then ''
>      sed -i 's:gnulib-tests::g' Makefile.in
>    '' else null;
> ```

Worked for me:

```
vin@catacendre nixpkgs % file result/bin/grep
result/bin/grep: Mach-O 64-bit executable x86_64
vin@catacendre nixpkgs % realpath ./result
/nix/store/vpcabk9qbxssqj3qcy9c3nag465mi3zw-gnugrep-3.11
```
