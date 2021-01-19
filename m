From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/nomad: add extraSettingsPaths option to nomad service
Date: Tue, 19 Jan 2021 17:06:55 +0000
Message-ID: <109761.rc560338833@nixpkgs.nixlore.dev>
In-Reply-To: <109761.patch.180006b23f82@nixpkgs.nixlore.dev>
References: <109761@nixpkgs.nixlore.dev> <109761.patch.180006b23f82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109761#discussion_r560338833
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -49,6 +49,18 @@ in
>          '';
>        };
>  
> +      settingsFiles = mkOption {
> +        type = types.listOf (types.oneOf [ types.path types.str ]);

```suggestion
        type = types.listOf types.path;
```

I don't think paths relative to the working directory make sense, even if it's supported. Such an indirection seems counterproductive. Let's keep it simple.
