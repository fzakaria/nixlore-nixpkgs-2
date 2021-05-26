From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Wed, 26 May 2021 07:23:53 +0000
Message-ID: <124055.rc639465453@nixpkgs.nixlore.dev>
In-Reply-To: <124055.patch.885512d693d4@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.patch.885512d693d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r639465453
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -0,0 +1,270 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    assertions = [
> +      { assertion = cfg.adminUser.activate -> cfg.database.postgres.setup;
> +        message = ''
> +          Unable to automatically activate the admin-user if no local DB-managed for

"locally managed DB"?
