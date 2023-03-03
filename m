From: "LongerHV" <LongerHV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Fri, 03 Mar 2023 11:52:16 +0000
Message-ID: <180469.rc1124352520@nixpkgs.nixlore.dev>
In-Reply-To: <180469.patch.f1a2adbcbb53@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev> <180469.patch.f1a2adbcbb53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#discussion_r1124352520
X-GitHub-Login: LongerHV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/authelia.nix b/nixos/modules/services/web-servers/authelia.nix
> @@ -0,0 +1,181 @@
> [...]
> +        type = types.path;
> +        default = null;
> +        description = ''
> +          Path to your storage encryption key.
> +        '';
> +      };
> +
> +      settings = mkOption {

`settings` option can be supplemented by an additional `settingsFile` option. It is useful, if you want to add client secrets, but don't want the to be visible in code.

https://github.com/LongerHV/nixos-configuration/blob/75f48d7d6853d355b8ad46cc1cda09436b97ed03/modules/nixos/authelia.nix#L25
