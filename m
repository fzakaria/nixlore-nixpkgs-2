From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Add mkPostMerge
Date: Thu, 27 Jan 2022 23:20:35 +0000
Message-ID: <157070.rc794081517@nixpkgs.nixlore.dev>
In-Reply-To: <157070.patch.40045d79b6a3@nixpkgs.nixlore.dev>
References: <157070@nixpkgs.nixlore.dev> <157070.patch.40045d79b6a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157070#discussion_r794081517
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

that does not look right. pushing down `postmerge` is a guarantee for indecipherable type errors at eval time when a non-leaf option is `mkPostMerge`d.
