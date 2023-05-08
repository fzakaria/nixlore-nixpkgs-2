From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] With lib is bad
Date: Mon, 08 May 2023 00:13:58 +0000
Message-ID: <229030.rc1186938579@nixpkgs.nixlore.dev>
In-Reply-To: <229030@nixpkgs.nixlore.dev>
References: <229030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229030#discussion_r1186938579
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
> @@ -3,12 +3,9 @@
>  
>  { options, config, lib, pkgs, ... }:
>  
> -with lib;
> -
>  let
>    qemu-common = import ../../lib/qemu-common.nix { inherit lib pkgs; };

```suggestion
  qemu-common = import ../../lib/qemu-common.nix { inherit lib pkgs; };
  
  inherit (lib)
    mkOverride
    ;
```
