From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/spice-webdavd: init
Date: Sun, 14 Aug 2022 05:48:20 +0000
Message-ID: <186536.rc945232668@nixpkgs.nixlore.dev>
In-Reply-To: <186536.patch.9c52987b51dc@nixpkgs.nixlore.dev>
References: <186536@nixpkgs.nixlore.dev> <186536.patch.9c52987b51dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186536#discussion_r945232668
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/spice-webdavd.nix b/nixos/modules/services/misc/spice-webdavd.nix
> @@ -0,0 +1,34 @@
> [...]
> +      enable = mkEnableOption "Spice guest webdav proxy daemon";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    # pretty useless without these
> +    services.davfs2.enable = true;
> +    services.avahi.enable = true;

doesn't avahi have other things enabled by default that you may not want? there's not much of a better way to do this but it shouldn't interact with other things. (And it probably won't, since `nssmdns` is `false`-by-default. Maybe add a warning/assertion?)
