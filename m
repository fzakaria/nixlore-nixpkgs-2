From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Sun, 31 Oct 2021 22:24:12 +0000
Message-ID: <143820.rc739884680@nixpkgs.nixlore.dev>
In-Reply-To: <143820@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#discussion_r739884680
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -268,6 +268,16 @@ else let
> [...]
> +      jscall = derivation {
> +        inherit (stdenv.hostPlatform) system;
> +        name = "jscall";
> +        src = ../generic/jscall.c;
> +        builder = stdenv.shell;
> +        args = [ "-e" "-c" ''
> +            ${stdenv.cc}/bin/cc -o $out $src
> +        '' ];

```suggestion
        args = [
          "-e"
          "-c"
          "${stdenv.cc}/bin/cc -o $out $src"
        ];
```
