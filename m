From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Thu, 21 Jan 2021 21:45:12 +0000
Message-ID: <109561.rc562217422@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc559269148@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc559269148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r562217422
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

Thank you! That makes sense. One other question: Settings itself is ultimately written (in it's entirety) as the configuration yaml (dendrite.yaml). There are probably other settings that I would want to declare without associated options which would be used to populate the command line flags to the daemon, which I'm currently doing with options (since if I put these under settings, they will be incorrectly written to the yaml). Is there a convention for multiple submodules that you had in mind, when you have multiple different configuration files for example?
