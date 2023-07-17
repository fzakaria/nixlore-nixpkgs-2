From: "n0emis" <n0emis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-sliding-sync: init
Date: Mon, 17 Jul 2023 10:06:30 +0000
Message-ID: <243550.rc1265137971@nixpkgs.nixlore.dev>
In-Reply-To: <243550.rc1264371980@nixpkgs.nixlore.dev>
References: <243550@nixpkgs.nixlore.dev> <243550.rc1264371980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243550#discussion_r1265137971
X-GitHub-Login: n0emis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-sliding-sync.nix b/nixos/modules/services/matrix/matrix-sliding-sync.nix
> @@ -0,0 +1,63 @@
> [...]
> +      type = lib.types.port;
> +      default = 8449;
> +      description = lib.mdDoc ''
> +        The port under which the sliding sync proxy should listen.
> +      '';
> +    };
> +
> +    environmentFile = lib.mkOption {

hmm, i would prefer to at least have a built-in way to specify a secret file; for migrating etc. I prefer to always have all secrets deployed, so there is no state (except database) on the systems which is needed for running
