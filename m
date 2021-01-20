From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: add impure-cmds
Date: Wed, 20 Jan 2021 01:56:20 +0000
Message-ID: <109626.rc560621549@nixpkgs.nixlore.dev>
In-Reply-To: <109626.rc559206840@nixpkgs.nixlore.dev>
References: <109626@nixpkgs.nixlore.dev> <109626.rc559206840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109626#discussion_r560621549
X-GitHub-Login: veprbl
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

Actually, the original form does produce a valid platform list when introspected. I did not realize that.
