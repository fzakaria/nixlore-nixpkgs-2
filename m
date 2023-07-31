From: "NukaDuka" <NukaDuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karma: use buildNpmPackage, 0.114 -> 0.115
Date: Mon, 31 Jul 2023 09:11:23 +0000
Message-ID: <245953.rc1279015475@nixpkgs.nixlore.dev>
In-Reply-To: <245953.patch.e75a8ae64834@nixpkgs.nixlore.dev>
References: <245953@nixpkgs.nixlore.dev> <245953.patch.e75a8ae64834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245953#discussion_r1279015475
X-GitHub-Login: NukaDuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/karma/default.nix b/pkgs/servers/monitoring/karma/default.nix
> @@ -1,37 +1,36 @@
> [...]
> +
> +  npmRoot = "ui";
>  
>    nativeBuildInputs = [
> -    nodejs_18
> +    nodejs
> +    npmHooks.npmConfigHook
>    ];

Thank you, this looks so, so much cleaner than before! For whatever reason, npmConfigHook was not detecting the npm dependencies on my system. It gave me the following error:

```
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/smx27hhdfy347sglcbm34rxh4fslsqa7-karma-0.115-go-modules.drv^*'
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/xfv9rds55ba8zx083sqpdb2h2qbl3j2d-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
Executing npmConfigHook
Configuring npm

ERROR: no dependencies were specified
Hint: set `npmDeps` if using these hooks individually. If this is happening with `buildNpmPackage`, please open an issue.
```


Implementing an override from https://github.com/NixOS/nixpkgs/pull/229953 seemed to do the trick, at least on my system.

```suggestion

  overrideModAttrs = oldAttrs: {
    nativeBuildInputs = lib.filter (drv: drv != npmHooks.npmConfigHook) oldAttrs.nativeBuildInputs;
    preBuild = null;
  };

```
