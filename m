From: "tgharib" <tgharib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] steam: many fixes
Date: Thu, 03 Feb 2022 15:07:29 +0000
Message-ID: <157907.rc798660141@nixpkgs.nixlore.dev>
In-Reply-To: <157907.patch.cc26ec0ba63f@nixpkgs.nixlore.dev>
References: <157907@nixpkgs.nixlore.dev> <157907.patch.cc26ec0ba63f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157907#discussion_r798660141
X-GitHub-Login: tgharib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -241,7 +202,14 @@ in buildFHSUserEnv rec {
> [...]
>      libvdpau
> -  ] ++ steamPackages.steam-runtime-wrapped.overridePkgs) ++ extraLibraries pkgs;
> +  ]
> +  ++ steamPackages.steam-runtime-wrapped.overridePkgs
> +  ++ extraLibraries pkgs;
> +
> +  extraLdConf = let
> +    paths = map (x: "/steamrt/${steam-runtime-wrapped.arch}/" + x) steam-runtime-wrapped.libs

* It appears this is using `/steamrt` as a custom path of the runtime but `STEAM_RUNTIME` is unset so wouldn't this cause a conflict with Steam?
* Is there a reason why we are using `/steamrt` over `~/.steam/root/ubuntu12_32/steam-runtime`? I think we should just follow Simon's recommendation of using default paths to make it easier for Simon to support the Steam package.
* `/steamrt` still appears to have the [incorrect directory layout](https://github.com/ValveSoftware/Dota-2/issues/2018#issuecomment-1028371648):

```bash
> ls /steamrt
amd64  i386  run.sh  setup.sh
```

Where is `/steamrt` coming from anyway?
