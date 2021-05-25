From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Tue, 25 May 2021 23:17:30 +0000
Message-ID: <124435.rc639269805@nixpkgs.nixlore.dev>
In-Reply-To: <124435.r668441885@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.r668441885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r639269805
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/conduit.nix b/nixos/modules/services/misc/conduit.nix
> @@ -0,0 +1,118 @@
> [...]
> +        defaultText = "pkgs.conduit";
> +        example = "pkgs.conduit";
> +        description = ''
> +          Package of the conduit matrix server to use.
> +        '';
> +      };
> +
> +      settings = mkOption {

I think it is a good pattern to add explicit configuration options within the submodule for required options or those that will almost always be set. `server_name` is a strong contender for this, maybe also `port`.
