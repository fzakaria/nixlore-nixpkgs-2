From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Mon, 18 Jan 2021 01:06:16 +0000
Message-ID: <109561.rc559269594@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc559269148@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc559269148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r559269594
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
> @@ -0,0 +1,342 @@
> [...]
> +        description = ''
> +          The directory where matrix-dendrite stores its stateful data such as
> +          certificates, media and uploads.
> +        '';
> +      };
> +      settings = lib.mkOption {
> +        type = lib.types.submodule {
> +          freeformType = settingsFormat.type;

Out of curiosity, when is it better to declare options under submodules vs options under the toplevel  `options.services.matrix-dendrite` ? The RFC emphasized limiting options, so I wasn't sure if putting them under a submodule is somehow "better". I want to understand this well, and hopefully contribute a bit to some tutorials and documentation.
