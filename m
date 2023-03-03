From: "LongerHV" <LongerHV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Fri, 03 Mar 2023 16:04:48 +0000
Message-ID: <180469.rc1124666939@nixpkgs.nixlore.dev>
In-Reply-To: <180469.rc1124352520@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev> <180469.rc1124352520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#discussion_r1124666939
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

Unfortunatelly client secrets must be defined in the configuration file, see this [issue](https://github.com/authelia/authelia/issues/3249).
I have most configuration in plain nix, but client specific stuff is encrypted with agenix and passed to authelia as a second config file.
