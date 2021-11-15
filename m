From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] stdenv: add pure Linux stdenv support for powerpc64le and sparc64
Date: Mon, 15 Nov 2021 10:46:03 +0000
Message-ID: <141448.rc749204049@nixpkgs.nixlore.dev>
In-Reply-To: <141448.patch.44cdd2c337b3@nixpkgs.nixlore.dev>
References: <141448@nixpkgs.nixlore.dev> <141448.patch.44cdd2c337b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141448#discussion_r749204049
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
> @@ -1,25 +1,37 @@
> [...]
>  let
> -  pkgs = import ../../.. { inherit localSystem crossSystem; };
>    libc = pkgs.stdenv.cc.libc;
> +  systemSuffix =
> +    if crossSystem == null
> +    then "-${localSystem.system}"
> +    else "-${localSystem.system}-to-${crossSystem.system}";
> +  stageSuffix = if stage == null then "" else "-${stage}";

```suggestion
  stageSuffix = lib.optionalString (stage != null) "-${stage}";
```
