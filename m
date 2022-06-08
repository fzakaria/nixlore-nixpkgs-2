From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] schleuder: init
Date: Wed, 08 Jun 2022 13:40:16 +0000
Message-ID: <162808.rc892390535@nixpkgs.nixlore.dev>
In-Reply-To: <162808.rc889529697@nixpkgs.nixlore.dev>
References: <162808@nixpkgs.nixlore.dev> <162808.rc889529697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162808#discussion_r892390535
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/schleuder.nix b/nixos/modules/services/mail/schleuder.nix
> @@ -0,0 +1,100 @@
> [...]
> +      default = [];
> +      example = ["securelists.example.com"];
> +      };
> +    */
> +    settings = lib.mkOption {
> +      description = "Settings for schleuder.yml";
> +      type = settingsFormat.type;
> +      default = { };

Is that better than setting `settings.keyserver = lib.mkDefault "keys.openpgp.org";` in `config`? That certainly seems simpler.
