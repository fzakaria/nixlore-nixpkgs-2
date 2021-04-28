From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] better lxd support
Date: Wed, 28 Apr 2021 11:42:19 +0000
Message-ID: <120965.rc622093972@nixpkgs.nixlore.dev>
In-Reply-To: <120965.rc621844317@nixpkgs.nixlore.dev>
References: <120965@nixpkgs.nixlore.dev> <120965.rc621844317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120965#discussion_r622093972
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxc-container.nix b/nixos/modules/virtualisation/lxc-container.nix
> @@ -1,26 +1,137 @@
> [...]
> -    ''
> +      storeContents = [
> +        {
> +          object = config.system.build.toplevel;
> +          symlink = "none";
> +        }
> +        {
> +          object = pkgs.stdenv;

Interesting. Not sure why we would prefer a full environment with compiler instead of a minimal "more pure" system. I would say it was probably not discussed back then?
