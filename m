From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Sun, 10 Sep 2023 13:14:58 +0000
Message-ID: <241973.rc1320768318@nixpkgs.nixlore.dev>
In-Reply-To: <241973.rc1320740906@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.rc1320740906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1320768318
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -154,7 +197,108 @@ in {
> [...]
> +          description = lib.mdDoc ''
> +            The type of the listener, usually http.
> +          '';
> +        };
> +
> +        tls = mkOption {
> +          type = types.bool;
> +          default = true;

There's no particular reason for this default as far as I can tell. I didn't change anything here, I just extracted the type definition for listeners to be able to reuse it for `services.matrix-synapse.settings.listeners` and `services.matrix-synapse.workers.*.worker_listeners`.

If workers are enabled, you have to terminate TLS at a reverse proxy anyway, so it'd probably make sense to default it to `false` anyway including for the main process. What do you think?
