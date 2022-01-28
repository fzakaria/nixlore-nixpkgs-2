From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Add mkPostMerge
Date: Fri, 28 Jan 2022 00:13:32 +0000
Message-ID: <157070.rc794103235@nixpkgs.nixlore.dev>
In-Reply-To: <157070.rc794081517@nixpkgs.nixlore.dev>
References: <157070@nixpkgs.nixlore.dev> <157070.rc794081517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157070#discussion_r794103235
X-GitHub-Login: pennae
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

ah, i mislinked where the postmerge nodes go. this looks fine in fact.
