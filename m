From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-sliding-sync: init
Date: Tue, 18 Jul 2023 12:02:46 +0000
Message-ID: <243550.rc1266670567@nixpkgs.nixlore.dev>
In-Reply-To: <243550.rc1264370917@nixpkgs.nixlore.dev>
References: <243550@nixpkgs.nixlore.dev> <243550.rc1264370917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243550#discussion_r1266670567
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-sliding-sync.nix b/nixos/modules/services/matrix/matrix-sliding-sync.nix
> @@ -0,0 +1,63 @@
> [...]
> +      ensureUsers = [ rec {
> +        name = "matrix-sliding-sync";
> +        ensurePermissions."DATABASE \"${name}\"" = "ALL PRIVILEGES";
> +      } ];
> +    };
> +
> +    systemd.services.matrix-sliding-sync = {
> +      after = [ "matrix-synapse.service" "postgresql.service" ];

Technically speaking, this sliding sync proxy isn't limited to synapse, but instead could also be used with `services.dendrite` and `services.conduit`. Though the latter is currently in the progress implementing sliding sync natively.
