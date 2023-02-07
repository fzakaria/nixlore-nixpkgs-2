From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.nix-daemon: refactor into mkRemoteBuilderDesc
Date: Tue, 07 Feb 2023 17:29:04 +0000
Message-ID: <189837.rc1098984466@nixpkgs.nixlore.dev>
In-Reply-To: <189837.r1287590483@nixpkgs.nixlore.dev>
References: <189837@nixpkgs.nixlore.dev> <189837.r1287590483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189837#discussion_r1098984466
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -677,24 +566,10 @@ in
> [...]
> -            ]
> -            ++ optional (isNixAtLeast "2.4pre") (if machine.publicHostKey != null then machine.publicHostKey else "-")))
> -            + "\n"
> -          )
> -          cfg.buildMachines;
> +      text = map
> +        # TODO eval here
> +        concatMapStringsSep "\n" renderRemoteBuilder cfg.buildMachines

```suggestion
        concatMapStringsSep "\n" (bm: bm.rendered) cfg.buildMachines
```
