From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/mattermost: add secretFile option for declarative configs
Date: Wed, 02 Mar 2022 10:42:15 +0000
Message-ID: <117046.c1056777436@nixpkgs.nixlore.dev>
In-Reply-To: <117046@nixpkgs.nixlore.dev>
References: <117046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117046#issuecomment-1056777436
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still getting an  error with `--impure`
```
» nix run --impure
warning: Git tree '/home/pinpox/module-review-flake' is dirty
error: the string '{
         "ServiceSettings": {
           "SiteURL": "",
           "WebsocketURL": "",
      
[...] Redcated JSON [...]

         },
         "ExportSettings": {
           "Directory": "./export",
           "RetentionDays": 30
         }
       }' is not allowed to refer to a store path (such as '/nix/store/hk389ylvhy82v8f3w5pyjaajfavx3xdg-mattermost-server-6.3.3')

       at /nix/store/7pa8041q6j2s15ccm763lzcw4z8dxh59-source/nixos/modules/services/web-apps/mattermost.nix:9:19:

            8|
            9|   defaultConfig = builtins.fromJSON (builtins.replaceStrings [ "\\u0026" ] [ "&" ]
             |                   ^
           10|     (readFile "${pkgs.mattermost}/config/config.json")
(use '--show-trace' to show detailed location information)
```

Regarding the `config.json` file, wouldn't it be easier for the nixos module to just use the environment variables instead? The [mattermost docs](https://docs.mattermost.com/configure/configuration-settings.html) say these override settings from `config.json` anyway:

```
Starting from Mattermost v3.8, you can use environment variables to manage the configuration. Environment variables override settings in config.json. If a change to a setting in config.json requires a restart for it to take effect, then changes to the corresponding environment variable also require a server restart.
```

> Also, does anyone know why me pushing the rebase apparently led to github automatically closing the PR and someone else merging it before I could reopen it? Seems weird …

The PR now also says `0 files changed` which seems wrong?
