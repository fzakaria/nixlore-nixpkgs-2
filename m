From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/navidrome: init module and test
Date: Sun, 06 Dec 2020 02:09:36 +0000
Message-ID: <106008.rc536934779@nixpkgs.nixlore.dev>
In-Reply-To: <106008.patch.f78a7f1820e6@nixpkgs.nixlore.dev>
References: <106008@nixpkgs.nixlore.dev> <106008.patch.f78a7f1820e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106008#discussion_r536934779
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -0,0 +1,66 @@
> [...]
> +          Configuration for Navidrome, see <link xlink:href="https://www.navidrome.org/docs/usage/configuration-options/"/> for supported values
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.navidrome = {

Wow looks like upstream has a great [unit](https://github.com/deluan/navidrome/blob/1be79fa945739c574151ddeb130588c94dff0dbb/contrib/navidrome.service) already worked out!

Maybe you can alter the `navidrome` package to include this unit and then use it instead of writing your own.

Bonus points awarded if you can file an issue upstream to have them fix their unit so it doesn't include a hard-coded reference to `/usr/bin`.
