From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nextcloud: Add option for using object storage as primary storage
Date: Fri, 01 Oct 2021 11:32:21 +0000
Message-ID: <139604.rc720169888@nixpkgs.nixlore.dev>
In-Reply-To: <139604.patch.c5d08ebee180@nixpkgs.nixlore.dev>
References: <139604@nixpkgs.nixlore.dev> <139604.patch.c5d08ebee180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139604#discussion_r720169888
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -375,13 +482,16 @@ in {
>          { assertion = !(acfg.dbpass != null && acfg.dbpassFile != null);
>            message = "Please specify no more than one of dbpass or dbpassFile";
>          }
> -        { assertion = ((acfg.adminpass != null || acfg.adminpassFile != null)
> -            && !(acfg.adminpass != null && acfg.adminpassFile != null));
> +        { assertion = (acfg.adminpass != null) != (acfg.adminpassFile != null);

Please do this in a separate commit. While the change itself seems correct, I'd prefer to always do it. That way maintainers don't get commits when bisecting for an issue with a lot of unrelated changes.
