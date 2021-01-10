From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/gitea: add cache option
Date: Sun, 10 Jan 2021 12:16:56 +0000
Message-ID: <108848.rc554559084@nixpkgs.nixlore.dev>
In-Reply-To: <108848.patch.f7be0e2a80e0@nixpkgs.nixlore.dev>
References: <108848@nixpkgs.nixlore.dev> <108848.patch.f7be0e2a80e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108848#discussion_r554559084
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -323,6 +330,15 @@ in
>      ];
>  
>      services.gitea.settings = {
> +
> +      cache = mkMerge [
> +        (mkIf cfg.useRedisCache {

`mkMerge` is not needed here.
