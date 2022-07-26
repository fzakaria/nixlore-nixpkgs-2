From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] portunus: init at 1.1.0-beta.2, nixos/portunus: init
Date: Tue, 26 Jul 2022 23:22:07 +0000
Message-ID: <182382.rc930489875@nixpkgs.nixlore.dev>
In-Reply-To: <182382.patch.49da90755b3c@nixpkgs.nixlore.dev>
References: <182382@nixpkgs.nixlore.dev> <182382.patch.49da90755b3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182382#discussion_r930489875
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/portunus.nix b/nixos/modules/services/misc/portunus.nix
> @@ -0,0 +1,280 @@
> [...]
> +      }
> +      {
> +        assertion = cfg.ldap.suffix != "";
> +        message = "services.portunus.ldap.suffix must be set.";
> +      }
> +      {
> +        assertion = cfg.dex.enable -> cfg.ldap.searchUserName != "";
> +        message = "services.portunus.dex.enable requires services.portunus.ldap.searchUserName to set.";

"to *be* set"
