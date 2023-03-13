From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] promscale: 0.10.0 -> 0.17.0
Date: Mon, 13 Mar 2023 05:49:23 +0000
Message-ID: <220812.rc1133466158@nixpkgs.nixlore.dev>
In-Reply-To: <220812.rc1133265727@nixpkgs.nixlore.dev>
References: <220812@nixpkgs.nixlore.dev> <220812.rc1133265727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220812#discussion_r1133466158
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/promscale/default.nix b/pkgs/servers/monitoring/prometheus/promscale/default.nix
> @@ -7,28 +7,27 @@
> [...]
>      "-s"
>      "-w"
>      "-X github.com/timescale/promscale/pkg/version.Version=${version}"
>      "-X github.com/timescale/promscale/pkg/version.CommitHash=${src.rev}"
>    ];
> -
> +  preBuild = ''
> +    # main module (github.com/timescale/promscale) does not contain package github.com/timescale/promscale/migration-tool/cmd/prom-migrator

Actually that was simply copied from the error log. When the `preBuild` action is commented out the build fails with 
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/c0w86l77j9jhxqdqiwwidya4nr57ayv2-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Building subPackage ./cmd/promscale
Building subPackage ./migration-tool/cmd/prom-migrator
main module (github.com/timescale/promscale) does not contain package github.com/timescale/promscale/migration-tool/cmd/prom-migrator
```
