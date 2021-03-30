From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Tue, 30 Mar 2021 22:04:48 +0000
Message-ID: <113244.rc604462129@nixpkgs.nixlore.dev>
In-Reply-To: <113244.rc604275029@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.rc604275029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r604462129
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -0,0 +1,200 @@
> [...]
> +        The python package to use. It should contain references to the *srht modules and also
> +        gunicorn.
> +      '';
> +    };
> +
> +    statePath = mkOption {
> +      type = types.path;
> +      default = "/var/sourcehut";

See https://github.com/NixOS/nixpkgs/pull/106697 for rationale on why `stateDir` should be conditionally provisioned, via `StateDirectory`.
