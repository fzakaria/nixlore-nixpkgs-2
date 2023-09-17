From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Sun, 17 Sep 2023 20:22:35 +0000
Message-ID: <241973.rc1328139939@nixpkgs.nixlore.dev>
In-Reply-To: <241973.rc1321990494@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.rc1321990494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1328139939
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -784,64 +988,123 @@ in {
> [...]
> +            name = "matrix-synapse-worker-${name}";
> +            value = lib.mkMerge [
> +              baseServiceConfig
> +              {
> +                description = "Synapse Matrix worker ${name}";
> +                # make sure the main process starts first for potential database migrations
> +                after = [ "matrix-synapse.service" ];
> +                serviceConfig = {

I've updated my Synapse instance to 1.91 and actually ran into this issue again. Workers were started before database migration was done and immediately exited with a failure. Simply starting them again fixed the issue though. The underlying issue with unit dependencies not being handled correctly is most likely an issue with either `systemd` itself or `switch-to-configuration.pl`.
To fix this for `matrix-synapse` I think the cleaner solution would be to add `RestartSec=1s` to the services and maybe set `Restart=always` instead of `Restart=on-failure`. This would allow for easier overriding for users of this module and would cause systemd to handle the wait before automatically restarting the worker services instead of having to handle this manually in a script.
