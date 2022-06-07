From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_coqPackages.coq-elpi:_1.13.0_=E2=86=92_1.14.0?=
Date: Tue, 07 Jun 2022 12:11:36 +0000
Message-ID: <176696.rc891139240@nixpkgs.nixlore.dev>
In-Reply-To: <176696.patch.a3f2abd14e51@nixpkgs.nixlore.dev>
References: <176696@nixpkgs.nixlore.dev> <176696.patch.a3f2abd14e51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176696#discussion_r891139240
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/elpi/default.nix b/pkgs/development/ocaml-modules/elpi/default.nix
> @@ -1,13 +1,16 @@
> [...]
>  , ppxlib_0_15, ppx_deriving_0_15
>  , coqPackages
> -, version ? "1.14.1"
> +, version ? if lib.versionAtLeast ocaml.version "4.07" then "1.15.0" else "1.14.1"
>  }:
>  with lib;
>  let fetched = coqPackages.metaFetch ({
> +    release."1.15.0".sha256 = "sha256:1ngdc41sgyzyz3i3lkzjhnj66gza5h912virkh077dyv17ysb6ar";

```suggestion
    release."1.15.2".sha256 = "sha256-XgopNP83POFbMNyl2D+gY1rmqGg03o++Ngv3zJfCn2s=";
    release."1.15.0".sha256 = "sha256:1ngdc41sgyzyz3i3lkzjhnj66gza5h912virkh077dyv17ysb6ar";
```
needed to test the coq-master branch of coq-elpi in CIs
