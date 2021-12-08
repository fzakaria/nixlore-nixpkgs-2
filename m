From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osticket: add module
Date: Wed, 08 Dec 2021 13:04:11 +0000
Message-ID: <148959.rc764846463@nixpkgs.nixlore.dev>
In-Reply-To: <148959.patch.41de34e73cc2@nixpkgs.nixlore.dev>
References: <148959@nixpkgs.nixlore.dev> <148959.patch.41de34e73cc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148959#discussion_r764846463
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/osticket/default.nix b/nixos/modules/services/misc/osticket/default.nix
> @@ -0,0 +1,282 @@
> [...]
> +        default = null;
> +        description = ''
> +          Path to custom favicon PNG image. This will be added to the page &lt;HEAD&gt; sections.
> +        '';
> +      };
> +
> +      # TODO make this nicer wrt getting the plugins, perhaps ship all plugins by default + allow extra
> +      plugins = mkOption {

It is possible this would be better as an argument to the derivation (when you move that to a separate file) than an option to the module... :thinking: Maybe `pkgs.osticket.withPackages (p: with p; [ slack ])`? :sweat_smile:
