From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codimd: 1.6.0 -> 1.7.0, rename to hedgedoc
Date: Mon, 30 Nov 2020 08:11:38 +0000
Message-ID: <105385.rc532409820@nixpkgs.nixlore.dev>
In-Reply-To: <105385.rc532299656@nixpkgs.nixlore.dev>
References: <105385@nixpkgs.nixlore.dev> <105385.rc532299656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105385#discussion_r532409820
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -3,33 +3,41 @@
> [...]
>  
>  let
> -  cfg = config.services.codimd;
> +  cfg = config.services.hedgedoc;
> +
> +  name = if versionAtLeast config.system.stateVersion "21.03"
> +    then "hedgedoc"
> +    else "codimd";

Doing so, you would break existing installations, which already have a user named `codimd`, uploads, maybe even their sqlite db placed under `/var/lib/codimd`, which is owned by this pre-existing user.
