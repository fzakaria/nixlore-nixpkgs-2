From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightd: 5.1 -> 5.2
Date: Sat, 13 Mar 2021 13:08:06 +0000
Message-ID: <116136.rc593749349@nixpkgs.nixlore.dev>
In-Reply-To: <116136.patch.0279db70edbd@nixpkgs.nixlore.dev>
References: <116136@nixpkgs.nixlore.dev> <116136.patch.0279db70edbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116136#discussion_r593749349
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/clight/clightd.nix b/pkgs/applications/misc/clight/clightd.nix
> @@ -9,39 +9,32 @@
> [...]
>    cmakeFlags = with lib;
> -     optional enableDdc "-DENABLE_DDC=1"
> +    [ "-DSYSTEMD_SERVICE_DIR=${placeholder "out"}/lib/systemd/system"
> +      "-DDBUS_CONFIG_DIR=${placeholder "out"}/etc/dbus-1/system.d"
> +      # systemd.pc has prefix=${systemd.out}
> +      "-DMODULE_LOAD_DIR=${placeholder "out"}/lib/modules-load.d"
> +    ]
> +  ++ optional enableDdc "-DENABLE_DDC=1"

```suggestion
    ] ++ optional enableDdc "-DENABLE_DDC=1"
```
