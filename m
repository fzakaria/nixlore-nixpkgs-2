From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Add module for maddy
Date: Wed, 08 Dec 2021 01:53:11 +0000
Message-ID: <137260.rc764491434@nixpkgs.nixlore.dev>
In-Reply-To: <137260.patch.ecd88f91a0aa@nixpkgs.nixlore.dev>
References: <137260@nixpkgs.nixlore.dev> <137260.patch.ecd88f91a0aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137260#discussion_r764491434
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
> @@ -0,0 +1,247 @@
> [...]
> +        home = "/var/lib/maddy";
> +        createHome = true;
> +        isSystemUser = true;
> +      };
> +    };
> +
> +    users.groups = mkIf (cfg.group == "maddy") {
> +      maddy = pkgs.lib.mkForce {

Why `mkForce`?

Additionally, I'm fairly certain we're deprecating the use of `pkgs.lib`, so this should have been written as `lib.mkForce`, without `pkgs`.
