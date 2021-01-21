From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Thu, 21 Jan 2021 21:38:41 +0000
Message-ID: <109561.rc562213971@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc559269148@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc559269148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r562213971
X-GitHub-Login: infinisil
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

For `settings`, a submodule is used to delimit where values can be freely set using `freeformType`. Within a `freeformType` submodule, you can declare values without having associated options. Whereas outside the submodule, every value needs to have an associated option (unless the parent module also has a `freeformType` set).
