From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: fix eval after #136909
Date: Tue, 05 Oct 2021 10:28:14 +0000
Message-ID: <140594.rc722104694@nixpkgs.nixlore.dev>
In-Reply-To: <140594.patch.5605467d47ae@nixpkgs.nixlore.dev>
References: <140594@nixpkgs.nixlore.dev> <140594.patch.5605467d47ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140594#discussion_r722104694
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -349,7 +349,7 @@ in
>        server = mkMerge [
>          {
>            DOMAIN = cfg.domain;
> -          STATIC_ROOT_PATH = cfg.staticRootPath;
> +          STATIC_ROOT_PATH = toString cfg.staticRootPath;

This used to be a `"${x}"` which is different from `toString`. The prior adds path-values to the store, whereas `toString` converts path-values to path strings without adding to the store.
