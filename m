From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kavita: init
Date: Mon, 01 May 2023 23:34:56 +0000
Message-ID: <228002.rc1181967255@nixpkgs.nixlore.dev>
In-Reply-To: <228002.rc1181915289@nixpkgs.nixlore.dev>
References: <228002@nixpkgs.nixlore.dev> <228002.rc1181915289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228002#discussion_r1181967255
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kavita.nix b/nixos/modules/services/web-apps/kavita.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +    users = {
> +      users.${cfg.user} = {
> +        description = "kavita service user";
> +        isSystemUser = true;
> +        group = cfg.user;
> +        home = cfg.dataDir;
> +        createHome = true;

It seems that tmpfiles is the most common way (even for persistent stuff), I'll do it that way, then.
