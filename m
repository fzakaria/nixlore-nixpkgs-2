From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/nomad: add extraSettingsPaths option to nomad service
Date: Sat, 23 Jan 2021 15:55:44 +0000
Message-ID: <109761.rc563167919@nixpkgs.nixlore.dev>
In-Reply-To: <109761.rc560340349@nixpkgs.nixlore.dev>
References: <109761@nixpkgs.nixlore.dev> <109761.rc560340349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109761#discussion_r563167919
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -49,6 +49,18 @@ in
> [...]
>        };
>  
> +      settingsFiles = mkOption {
> +        type = types.listOf (types.oneOf [ types.path types.str ]);
> +        default = [];
> +        description = ''
> +          Additional settings files used to configure nomad. These files
> +          will be watched for changes.

Sadly it isn't. This only works for values that are known at evaluation time, such as `config.environment.etc."nomad.json".source`. It results in a `X-Restart-Triggers` field which does not have any meaning besides changing the hash of the unit file. This means it will not read the contents of arbitrary paths at the host.
