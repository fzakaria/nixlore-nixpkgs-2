From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Thu, 09 Jun 2022 03:28:26 +0000
Message-ID: <162063.rc893036729@nixpkgs.nixlore.dev>
In-Reply-To: <162063.patch.829c611b489f@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev> <162063.patch.829c611b489f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#discussion_r893036729
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -86,23 +89,113 @@ let
> [...]
> +              echo "the config file being tested!"
> +              false
> +      fi
> +    '';
> +  };
> +
> +  mailOption =
> +    if foldr (n: a: a || n ? mail) false (attrValues cfg.settings)

Sorry for the late comment, but this doesn't seem to be accounting for when the user sets `mail = false` (so that `nomail` appears in the appropriate section in `logrotate.conf`).

In other words, if the user sets `mail = false` in one of the sections in the settings, the `--mail` option will get added even though no section in the settings actually sets `mail = true`.
