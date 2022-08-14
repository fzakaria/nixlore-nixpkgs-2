From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/spice-webdavd: init
Date: Sun, 14 Aug 2022 17:29:55 +0000
Message-ID: <186536.rc945320826@nixpkgs.nixlore.dev>
In-Reply-To: <186536.rc945232668@nixpkgs.nixlore.dev>
References: <186536@nixpkgs.nixlore.dev> <186536.rc945232668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186536#discussion_r945320826
X-GitHub-Login: tpwrules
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

I checked more carefully and our `phodav` doesn't have Avahi (which, AFAICT, is what needs DBus) support compiled in anyway. Therefore I just took all the Avahi and DBus stuff out.
