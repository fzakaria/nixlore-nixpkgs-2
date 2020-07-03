From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Fri, 03 Jul 2020 08:31:31 +0000
Message-ID: <92106.rc449452195@nixpkgs.nixlore.dev>
In-Reply-To: <92106.rc449322407@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev> <92106.rc449322407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#discussion_r449452195
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -104,47 +99,79 @@ in
> [...]
> -      serviceConfig.ExecStart = "${pkgs.transmission}/bin/transmission-daemon -f --port ${toString config.services.transmission.port} --config-dir ${settingsDir}";
> -      serviceConfig.ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> -      serviceConfig.User = cfg.user;
> -      serviceConfig.Group = cfg.group;
> -      # NOTE: transmission has an internal umask that also must be set (in settings.json)
> -      serviceConfig.UMask = "0002";
> +      preStart = ''
> +        cp -f ${settingsFile} '${cfg.home}/${settingsDir}/settings.json'

@ju1m I'd like to suggest a temporary workaround for:

```
TODO: switch to configGen.json once RFC0042 is implemented
```

In order to avoid having passwords in my store, I use on my personal prestart script:

```
          ${pkgs.jq.bin}/bin/jq -s add /var/lib/secrets/transmission.json ${settingsFile} > ${settingsDir}/settings.json
```

Where `/var/lib/secrets/transmission.json` is where I keep the private part of the settings in json format. Perhaps we could add a `credentialsFile` settings that will point to such a json file and it will be used to add the private credentials as in my `jq` command?

Also, a bit related to @aanderse's question, I think this:

```
settingsFile = pkgs.writeText "settings.json" (builtins.toJSON cfg.settings);
```

Is not needed, and we could craft that `jq` command to include the configured settings via `builtins.toJSON` directly.
