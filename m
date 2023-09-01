From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.catppuccin: unstable-2023-07-15 -> unstable-2023-08-21
Date: Fri, 01 Sep 2023 11:23:18 +0000
Message-ID: <252120.rc1312907035@nixpkgs.nixlore.dev>
In-Reply-To: <252120.rc1310004360@nixpkgs.nixlore.dev>
References: <252120@nixpkgs.nixlore.dev> <252120.rc1310004360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252120#discussion_r1312907035
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -92,12 +92,12 @@ in rec {
> [...]
> +    version = "unstable-2023-08-21";
>      src = fetchFromGitHub {
>        owner = "catppuccin";
>        repo = "tmux";
> -      rev = "e7b50832f9bc59b0b5ef5316ba2cd6f61e4e22fc";
> -      hash = "sha256-9ZfUqEKEexSh06QyR5C+tYd4tNfBi3PsA+STzUv4+/s=";
> +      rev = "7a284c98e5df4cc84a1a45ad633916f0b2b916b2";
> +      sha256 = "1w2vccjxsm8h82299w6vl4lqvlni5i1dsk65ny97cz8491dk25wg";

Using hash is the future because it makes using other hash algorithms easy and does not require code changes, just nix needs to understand it. This way overlay which change hashes also can't break which one of the main reasons why we should not change this back and forth. 

I got the hash by running rnix-hashes

```
 ▶ rnix-hashes 1w2vccjxsm8h82299w6vl4lqvlni5i1dsk65ny97cz8491dk25wg
SRI     sha256-jxcxW0gEfXaSt8VM3UIs0dKNKaHb8JSEQBBV3SVjW/A=
base16  8f17315b48047d7692b7c54cdd422cd1d28d29a1dbf09484401055dd25635bf0
base32  1w2vccjxsm8h82299w6vl4lqvlni5i1dsk65ny97cz8491dk25wg
base64  jxcxW0gEfXaSt8VM3UIs0dKNKaHb8JSEQBBV3SVjW/A=
```

but nix can also convert it but that is a little bit more verbose and does not guess the type

```
 ▶ nix hash to-sri sha256:1w2vccjxsm8h82299w6vl4lqvlni5i1dsk65ny97cz8491dk25wg
sha256-jxcxW0gEfXaSt8VM3UIs0dKNKaHb8JSEQBBV3SVjW/A=
```
