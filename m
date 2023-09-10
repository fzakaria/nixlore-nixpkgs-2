From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Sun, 10 Sep 2023 14:44:11 +0000
Message-ID: <241973.rc1320782916@nixpkgs.nixlore.dev>
In-Reply-To: <241973.rc1320759180@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.rc1320759180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1320782916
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

Just discussed it directly, but for the record: none of us found documentation for that, so e.g. official support is entirely unclear. Because of that we consider it explicitly out of scope. Also it'd require even more changes to the module (i.e. to allow running workers without a main synapse).
