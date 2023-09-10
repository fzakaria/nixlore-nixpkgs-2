From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Sun, 10 Sep 2023 12:16:38 +0000
Message-ID: <241973.rc1320759180@nixpkgs.nixlore.dev>
In-Reply-To: <241973.patch.24f6a70abfa3@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.patch.24f6a70abfa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1320759180
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -784,64 +1000,123 @@ in {
> [...]
> +                  chown matrix-synapse:matrix-synapse ${cfg.settings.signing_key_path}
> +                  chmod 0600 ${cfg.settings.signing_key_path}
> +                ''))
> +              ];
> +              ExecStart = ''
> +                ${cfg.package}/bin/synapse_homeserver \
> +                  ${ concatMapStringsSep "\n  " (x: "--config-path ${x} \\") ([ configFile ] ++ cfg.extraConfigFiles) }
> +                  --keys-directory ${cfg.dataDir}

I haven't found a way to distribute workers over >1 machine. Any chance you know if that's reasonably possible? The main issue I see with that is that workers require the keys directory from synapse itself (and me being unwilling to use e.g. NFS).

If not, then we can resolve this right away. Otherwise I'd be curious on how to do that (given that I've mentioned this and possible problems with it in a few comments above) and what/if adjustments are needed.
