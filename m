From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Sun, 10 Sep 2023 13:26:27 +0000
Message-ID: <241973.rc1320770142@nixpkgs.nixlore.dev>
In-Reply-To: <241973.rc1320759180@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.rc1320759180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1320770142
X-GitHub-Login: 999eagle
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

See above, it's not really documented anywhere upstream how distributing workers over multiple machines might work but I'm fairly certain it should technically work. This might be a thing to add in another PR though as it requires quite a bit more work.
