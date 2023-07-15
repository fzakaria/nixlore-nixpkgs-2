From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-sliding-sync: init
Date: Sat, 15 Jul 2023 10:04:30 +0000
Message-ID: <243550.rc1264371980@nixpkgs.nixlore.dev>
In-Reply-To: <243550.patch.18010665ca0c@nixpkgs.nixlore.dev>
References: <243550@nixpkgs.nixlore.dev> <243550.patch.18010665ca0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243550#discussion_r1264371980
X-GitHub-Login: emilylange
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

I would prefer a dedicated secret file specifically for `SYNCV3_SECRET` instead.
Or even dropping this altogether in favor of creating that secret dynamically on first start.

I might do a follow-up PR for that some time in the future
