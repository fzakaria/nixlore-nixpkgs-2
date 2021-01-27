From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove inherited stdenv.lib
Date: Wed, 27 Jan 2021 09:06:45 +0000
Message-ID: <110912.rc565137430@nixpkgs.nixlore.dev>
In-Reply-To: <110912.patch.3bbad8b041ce@nixpkgs.nixlore.dev>
References: <110912@nixpkgs.nixlore.dev> <110912.patch.3bbad8b041ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110912#discussion_r565137430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
> @@ -13,7 +13,8 @@
>  , csdp ? null
>  , version, coq-version ? null,
>  }@args:
> -let lib = import ../../../../build-support/coq/extra-lib.nix {inherit (stdenv) lib;}; in
> +let lib' = lib; in
> +let lib = import ../../../../build-support/coq/extra-lib.nix {lib = lib';}; in

```suggestion
let lib = import ../../../../build-support/coq/extra-lib.nix {inherit lib;}; in
```

That does not work?
