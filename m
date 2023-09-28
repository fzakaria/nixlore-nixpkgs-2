From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: enable structured attributes
Date: Thu, 28 Sep 2023 14:44:46 +0000
Message-ID: <237425.rc1340270942@nixpkgs.nixlore.dev>
In-Reply-To: <237425.patch.34bd54052818@nixpkgs.nixlore.dev>
References: <237425@nixpkgs.nixlore.dev> <237425.patch.34bd54052818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237425#discussion_r1340270942
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -72,31 +75,37 @@ let
> [...]
>    assert withPython2 -> throw "Python2 support has been removed from the neovim wrapper, please remove withPython2 and python2Env.";
>  
> -  symlinkJoin {
> +  stdenv.mkDerivation (finalAttrs: {
>        name = "neovim-${lib.getVersion neovim}${extraName}";
> +
> +      __structuredAttrs = true;
> +      unpackPhase = ":";

this might be a little better?

```suggestion
      dontUnpack = true;
```
