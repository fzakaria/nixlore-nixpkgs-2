From: "Minion3665" <Minion3665@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] privatebin: init at 1.5.2; nixos/privatebin: init, nixosTests.privatebin: init, pbincli: init at 0.3.5
Date: Sun, 30 Jul 2023 22:30:04 +0000
Message-ID: <234287.rc1278628355@nixpkgs.nixlore.dev>
In-Reply-To: <234287.patch.39510fd3ef27@nixpkgs.nixlore.dev>
References: <234287@nixpkgs.nixlore.dev> <234287.patch.39510fd3ef27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234287#discussion_r1278628355
X-GitHub-Login: Minion3665
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/privatebin.nix b/nixos/modules/services/web-apps/privatebin.nix
> @@ -0,0 +1,274 @@
> [...]
> +  config = {
> +    users.users.${user} = {
> +      inherit group;
> +
> +      isSystemUser = true;
> +      createHome = false;
> +    };
> +    users.users.${config.services.nginx.user}.extraGroups = [ group ];

even if we disable nginx in our own config (i.e. by overriding the default set on line 249), this line still tries to add the nginx user to the privatebin group. Perhaps we could have this line conditional on nginx still being enabled?
