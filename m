From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: add impure-cmds
Date: Tue, 19 Jan 2021 17:55:58 +0000
Message-ID: <109626.rc560373191@nixpkgs.nixlore.dev>
In-Reply-To: <109626.rc559206840@nixpkgs.nixlore.dev>
References: <109626@nixpkgs.nixlore.dev> <109626.rc559206840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109626#discussion_r560373191
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/impure-cmds/default.nix b/pkgs/os-specific/darwin/impure-cmds/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  mkImpureDrv = name: path:
> +    runCommandLocal "${name}-impure-darwin" {
> +      __impureHostDeps = [ path ];
> +
> +      meta = {
> +        platforms = lib.platforms.darwin;

I agree with you. This is kinda bikesheeding.
