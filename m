From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages: etc
Date: Thu, 15 Jul 2021 14:57:41 +0000
Message-ID: <116690.rc670542774@nixpkgs.nixlore.dev>
In-Reply-To: <116690.patch.8487cdff99ed@nixpkgs.nixlore.dev>
References: <116690@nixpkgs.nixlore.dev> <116690.patch.8487cdff99ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116690#discussion_r670542774
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
> @@ -11,10 +11,10 @@
> [...]
>  , glib, gnome, wrapGAppsHook
>  , csdp ? null
> -, version, coq-version ? null,
> +, version ? null, origin ? null, coq-version ? null,
>  }@args:
> -let lib' = lib; in
> -let lib = import ../../../../build-support/coq/extra-lib.nix {lib = lib';}; in
> +let lib = import ../../../../build-support/coq/extra-lib.nix

Unrelated to this PR but shouldn't `extra-lib` be provided as an argument (in `callPackage`) instead? This would make it easier to use the `coq-overlay` feature from the Coq Nix Toolbox I think.
