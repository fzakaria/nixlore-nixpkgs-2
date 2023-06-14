From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin-builder: use port 31022 by default
Date: Wed, 14 Jun 2023 09:51:08 +0000
Message-ID: <236389.rc1229332745@nixpkgs.nixlore.dev>
In-Reply-To: <236389.patch.edef4868982e@nixpkgs.nixlore.dev>
References: <236389@nixpkgs.nixlore.dev> <236389.patch.edef4868982e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236389#discussion_r1229332745
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -240,5 +241,5 @@ impure-cmds // appleSourcePackages // chooseLibs // {
>        };
>  
>      in
> -      nixos.config.system.build.macos-builder-installer;
> +      nixos.config.system.build.macos-builder-installer) { config = { }; };

```suggestion
      nixos.config.system.build.macos-builder-installer) { modules = [ ]; };
```

Consistent with `nixpkgsFlake.lib.nixosSystem` and `evalModules`. Use `++` in `imports`.
