From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Wed, 26 May 2021 07:38:54 +0000
Message-ID: <124055.rc639475364@nixpkgs.nixlore.dev>
In-Reply-To: <124055.patch.885512d693d4@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.patch.885512d693d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r639475364
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -0,0 +1,270 @@
> [...]
> +        plausible-postgres = {
> +          after = [ "postgresql.service" ];
> +          bindsTo = [ "postgresql.service" ];
> +          requiredBy = [ "plausible.service" ];
> +          partOf = [ "plausible.service" ];
> +          serviceConfig.Type = "oneshot";
> +          script = ''
> +            if [ ! -e /var/lib/plausible/.db-setup ]; then

We could use `ConditionPathExists` in the unit for this?
