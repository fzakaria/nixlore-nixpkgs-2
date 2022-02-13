From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] keyd: init at 2.2.5-beta and Keyd module
Date: Sun, 13 Feb 2022 15:05:43 +0000
Message-ID: <158793.rc805347872@nixpkgs.nixlore.dev>
In-Reply-To: <158793.rc804702226@nixpkgs.nixlore.dev>
References: <158793@nixpkgs.nixlore.dev> <158793.rc804702226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158793#discussion_r805347872
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/keyd.nix b/nixos/modules/services/hardware/keyd.nix
> @@ -0,0 +1,69 @@
> [...]
> +        defaultText = literalExpression "pkgs.keyd";
> +        description = ''
> +          KeyD Package to use
> +        '';
> +      };
> +
> +      configuration = mkOption {
> +        type = types.lines;

Not exactly filepath since `keyd` expects it's configs under `/etc/keyd` but I've made it possible to have multiple config files in the latest commit
