From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: add dhtBootstrapNodes option
Date: Tue, 01 Nov 2022 20:14:29 +0000
Message-ID: <199016.rc1010858321@nixpkgs.nixlore.dev>
In-Reply-To: <199016.patch.7c6139f5904f@nixpkgs.nixlore.dev>
References: <199016@nixpkgs.nixlore.dev> <199016.patch.7c6139f5904f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199016#discussion_r1010858321
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -286,6 +309,13 @@ in
>            ${pkgs.jq}/bin/jq --slurp add ${settingsFile} '${cfg.credentialsFile}' |
>            install -D -m 600 -o '${cfg.user}' -g '${cfg.group}' /dev/stdin \
>             '${cfg.home}/${settingsDir}/settings.json'
> +          ${lib.optionalString (cfg.dhtBootstrapNodes != [ ]) ''

I recommend to do something like this
```
let
  bootstrapFile = pkgs.writeText "dht.bootstrap"
    (lib.concatMapStrings (node: "${node.host} ${toString node.port}\n") cfg.dhtBootstrapNodes)
in
''
  ln -sf ${bootstrapFile} ${cfg.home}/${settingsDir}
''
```
over using a here-doc string. This pattern tends to break in subtle ways due to parameter expansions.
