From: "babbaj" <babbaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Add mkPostMerge
Date: Thu, 27 Jan 2022 23:58:50 +0000
Message-ID: <157070.rc794097693@nixpkgs.nixlore.dev>
In-Reply-To: <157070.rc794081517@nixpkgs.nixlore.dev>
References: <157070@nixpkgs.nixlore.dev> <157070.rc794081517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157070#discussion_r794097693
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -681,6 +686,8 @@ rec {
>        map (mapAttrs (n: v: mkIf cfg.condition v)) (pushDownProperties cfg.content)
>      else if cfg._type or "" == "override" then
>        map (mapAttrs (n: v: mkOverride cfg.priority v)) (pushDownProperties cfg.content)
> +    else if cfg._type or "" == "postmerge" then
> +      map (mapAttrs (n: v: mkPostMerge cfg.f v)) (pushDownProperties cfg.content)

It just makes sure that the content argument is in the same form as all the other definitions
