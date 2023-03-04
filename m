From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Sat, 04 Mar 2023 10:34:46 +0000
Message-ID: <180469.rc1125438556@nixpkgs.nixlore.dev>
In-Reply-To: <180469.rc1124350817@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev> <180469.rc1124350817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#discussion_r1125438556
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/authelia.nix b/nixos/modules/services/web-servers/authelia.nix
> @@ -0,0 +1,181 @@
> [...]
> +        type = types.str;
> +      };
> +      group = mkOption {
> +        default = "authelia-${name}";
> +        type = types.str;
> +      };
> +
> +      jwtSecretFile = mkOption {

added environmentVariables. moved the secrets under `secrets.X`. Have the sanity check for the 2 required secrets but have an opt-out under `secrets.manual = true;`
