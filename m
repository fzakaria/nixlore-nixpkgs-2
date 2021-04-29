From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] better lxd support
Date: Thu, 29 Apr 2021 06:45:44 +0000
Message-ID: <120965.rc622774274@nixpkgs.nixlore.dev>
In-Reply-To: <120965.rc621844317@nixpkgs.nixlore.dev>
References: <120965@nixpkgs.nixlore.dev> <120965.rc621844317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120965#discussion_r622774274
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

The idea was being able to rebuild offline, as rebuild did download some stdenv things when running nixos-rebuild switch. Do you think this is a feature that's worth having?
