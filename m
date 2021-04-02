From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] Support more FUSE packages on Darwin
Date: Fri, 02 Apr 2021 01:34:35 +0000
Message-ID: <118269.rc606029073@nixpkgs.nixlore.dev>
In-Reply-To: <118269.rc605881742@nixpkgs.nixlore.dev>
References: <118269@nixpkgs.nixlore.dev> <118269.rc605881742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118269#discussion_r606029073
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fusepy/default.nix b/pkgs/development/python-modules/fusepy/default.nix
> @@ -18,7 +19,9 @@ buildPythonPackage rec {
>    # No tests included
>    doCheck = false;
>  
> -  patchPhase = ''
> +  # On macOS, users are expected to install macFUSE. This means fusepy should
> +  # be able to find libfuse in /usr/local/lib.
> +  patchPhase = lib.optionalString (!stdenv.isDarwin) ''

I get a syntax error without the parens:

```
error: syntax error, unexpected '!', expecting ';', at /Users/midchildan/Documents/src/repos/github.com/NixOS/nixpkgs/pkgs/development/python-modules/fusepy/default.nix:24:35
```
