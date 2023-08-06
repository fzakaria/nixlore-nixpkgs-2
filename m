From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] privatebin: init at 1.5.2; nixos/privatebin: init, nixosTests.privatebin: init, pbincli: init at 0.3.5
Date: Sun, 06 Aug 2023 13:41:33 +0000
Message-ID: <234287.rc1285220781@nixpkgs.nixlore.dev>
In-Reply-To: <234287.rc1285219086@nixpkgs.nixlore.dev>
References: <234287@nixpkgs.nixlore.dev> <234287.rc1285219086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234287#discussion_r1285220781
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/privatebin.nix b/nixos/modules/services/web-apps/privatebin.nix
> @@ -0,0 +1,278 @@
> [...]
> +  config = {
> +    users.users.${user} = {
> +      inherit group;
> +
> +      isSystemUser = true;
> +      createHome = false;
> +    };
> +    users.users.${config.services.nginx.user}.extraGroups = mkIf config.services.nginx.enable [ group ];

Dang it. Should be fixed now.
