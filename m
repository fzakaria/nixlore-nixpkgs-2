From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Fri, 03 Mar 2023 12:49:46 +0000
Message-ID: <180469.rc1124411417@nixpkgs.nixlore.dev>
In-Reply-To: <180469.rc1124352520@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev> <180469.rc1124352520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#discussion_r1124411417
X-GitHub-Login: 06kellyjac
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

Well the client secrets won't be within nix but the secrets will still be in the config file which is still not really recommended. I did intend to add a settingsFile option though.

https://www.authelia.com/configuration/methods/secrets

I'll add that now and I think I'll add a sanity check
