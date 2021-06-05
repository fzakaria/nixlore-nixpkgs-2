From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Sat, 05 Jun 2021 15:42:22 +0000
Message-ID: <113244.rc646004894@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.6c4a9c6c6eec@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.6c4a9c6c6eec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r646004894
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -0,0 +1,197 @@
> [...]
> +    environment.etc."sr.ht/config.ini".source =
> +      settingsFormat.generate "sourcehut-config.ini" (mapAttrsRecursive
> +        (
> +          path: v: if v == null then "" else v
> +        )
> +        cfg.settings);
> +
> +    environment.systemPackages = [ cfg.python ];

Is this really necessary?
