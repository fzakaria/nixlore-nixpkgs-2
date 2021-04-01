From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] Support more FUSE packages on Darwin
Date: Thu, 01 Apr 2021 19:02:22 +0000
Message-ID: <118269.rc605881742@nixpkgs.nixlore.dev>
In-Reply-To: <118269.patch.701288f79acb@nixpkgs.nixlore.dev>
References: <118269@nixpkgs.nixlore.dev> <118269.patch.701288f79acb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118269#discussion_r605881742
X-GitHub-Login: SuperSandro2000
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

```suggestion
  patchPhase = lib.optionalString !stdenv.isDarwin ''
```
