From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] schleuder: init
Date: Sat, 04 Jun 2022 13:13:50 +0000
Message-ID: <162808.rc889529697@nixpkgs.nixlore.dev>
In-Reply-To: <162808.patch.1dabedae3e41@nixpkgs.nixlore.dev>
References: <162808@nixpkgs.nixlore.dev> <162808.patch.1dabedae3e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162808#discussion_r889529697
X-GitHub-Login: mweinelt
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

Probably best to go for a submodule with a `freeformType = format.type` instead, so we can have some sane presets.

I wouldn't want anyone to be inspired by https://0xacab.org/schleuder/schleuder/-/blob/master/etc/schleuder.yml#L34. We can do such much better.
