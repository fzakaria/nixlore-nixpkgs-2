From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add Nixpkgs invocation helper modules
Date: Thu, 03 Aug 2023 17:23:02 +0000
Message-ID: <231940.rc1283504817@nixpkgs.nixlore.dev>
In-Reply-To: <231940.patch.fa1a58df165b@nixpkgs.nixlore.dev>
References: <231940@nixpkgs.nixlore.dev> <231940.patch.fa1a58df165b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231940#discussion_r1283504817
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -12,6 +12,20 @@
>        lib = import ./lib;
>  
>        forAllSystems = lib.genAttrs lib.systems.flakeExposed;
> +
> +      pkgsMemoizer = { pkgs, inputsSet, ... }:
> +        let system = lib.systems.toLosslessStringMaybe inputsSet.hostPlatform.value.system;

```suggestion
        let system = lib.systems.toLosslessStringMaybe inputsSet.hostPlatform.value.system;
```

Calling this on `system` sounds wrong :laughing:
