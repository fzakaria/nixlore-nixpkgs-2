From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ocamlformat 0 25 1
Date: Tue, 04 Jul 2023 11:52:05 +0000
Message-ID: <227229.rc1251923145@nixpkgs.nixlore.dev>
In-Reply-To: <227229.rc1247174172@nixpkgs.nixlore.dev>
References: <227229@nixpkgs.nixlore.dev> <227229.rc1247174172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227229#discussion_r1251923145
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocamlformat/generic.nix b/pkgs/development/ocaml-modules/ocamlformat/generic.nix
> @@ -0,0 +1,63 @@
> +{ lib, fetchurl, ocaml-ng, version }:
> +
> +# The ocamlformat package have been split into two in version 0.25.1:
> +# one for the library and one for the executable.
> +# Both have the same sources and very similar dependencies.
> +
> +with ocaml-ng.ocamlPackages;

It would make sense indeed. That wouldn't be the first package defined in `ocamlPackages` and re-exported on all-packages, `reason` is like this too:

```
  inherit (ocamlPackages) reason;
```

I can work on this.
