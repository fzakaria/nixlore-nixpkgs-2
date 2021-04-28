From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] better lxd support
Date: Wed, 28 Apr 2021 06:25:07 +0000
Message-ID: <120965.rc621850078@nixpkgs.nixlore.dev>
In-Reply-To: <120965.rc621844317@nixpkgs.nixlore.dev>
References: <120965@nixpkgs.nixlore.dev> <120965.rc621844317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120965#discussion_r621850078
X-GitHub-Login: mkg20001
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

Docker profile also included it in their tarball, but I can remove it if that's better
