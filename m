From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/nomad: add extraSettingsPaths option to nomad service
Date: Tue, 19 Jan 2021 17:11:28 +0000
Message-ID: <109761.rc560342066@nixpkgs.nixlore.dev>
In-Reply-To: <109761.patch.180006b23f82@nixpkgs.nixlore.dev>
References: <109761@nixpkgs.nixlore.dev> <109761.patch.180006b23f82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109761#discussion_r560342066
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -49,6 +49,18 @@ in
> [...]
> +        type = types.listOf (types.oneOf [ types.path types.str ]);
> +        default = [];
> +        description = ''
> +          Additional settings files used to configure nomad. These files
> +          will be watched for changes.
> +        '';
> +        example = literalExample ''
> +          [ "/etc/awesome.nomad.json" ]

This could be more informative. Not sure which is more realistic, but we can add both.

```suggestion
          [ "/etc/nomad-mutable.json" "/run/keys/nomad-with-secrets.json" ]
```
