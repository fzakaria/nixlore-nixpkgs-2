From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: Allow making _module.args internal
Date: Fri, 08 Apr 2022 18:33:01 +0000
Message-ID: <167776.rc846384364@nixpkgs.nixlore.dev>
In-Reply-To: <167776.patch.14aa201b658f@nixpkgs.nixlore.dev>
References: <167776@nixpkgs.nixlore.dev> <167776.patch.14aa201b658f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167776#discussion_r846384364
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -156,7 +156,10 @@ rec {
>              type = types.lazyAttrsOf types.raw;
>              # Only render documentation once at the root of the option tree,
>              # not for all individual submodules.
> -            internal = prefix != [];
> +            # Allow other mkOption decls to make this internal regardless.
> +            ${if prefix == []
> +              then null # unset; default is true

I'm pretty sure the default is `false`? How does this even still get rendered with that?
