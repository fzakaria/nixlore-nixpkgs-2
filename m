From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] better lxd support
Date: Wed, 28 Apr 2021 06:25:44 +0000
Message-ID: <120965.rc621850355@nixpkgs.nixlore.dev>
In-Reply-To: <120965.rc621845048@nixpkgs.nixlore.dev>
References: <120965@nixpkgs.nixlore.dev> <120965.rc621845048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120965#discussion_r621850355
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxc-container.nix b/nixos/modules/virtualisation/lxc-container.nix
> @@ -1,26 +1,137 @@
> [...]
>    ];
>  
> -  # Allow the user to login as root without password.
> -  users.users.root.initialHashedPassword = mkOverride 150 "";
> +  options = {
> +    virtualisation.lxc = {
> +      templates = mkOption {
> +        description = "Templates for LXD";

One template is in nixos/maintainers/script/lxd/lxd-image.nix. I'll add docs.
