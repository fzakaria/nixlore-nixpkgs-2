From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/nomad: add extraSettingsPaths option to nomad service
Date: Tue, 19 Jan 2021 17:03:37 +0000
Message-ID: <109761.rc560336516@nixpkgs.nixlore.dev>
In-Reply-To: <109761.patch.180006b23f82@nixpkgs.nixlore.dev>
References: <109761@nixpkgs.nixlore.dev> <109761.patch.180006b23f82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109761#discussion_r560336516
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

```suggestion
      extraSettingsPaths = mkOption {
```

Consistent with https://github.com/NixOS/nixpkgs/pull/108411 (currently `extraConfigPaths` but I'll change it to `extraSettingsPaths` to be in line with RFC42, even if not technically necessary)

`extra`: it's added to the usual config. Even `lib.mkForce` will not unset the built-in config file.
`paths`: is more accurate, because directories are supported. Also a `file` can be understood as its contents whereas this option shouldn't have to know about the contents.
