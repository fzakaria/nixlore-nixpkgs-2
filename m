From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] realmd: init
Date: Sat, 25 Nov 2023 17:53:06 +0000
Message-ID: <181145.rc1405186866@nixpkgs.nixlore.dev>
In-Reply-To: <181145.patch.0f3c07d6d749@nixpkgs.nixlore.dev>
References: <181145@nixpkgs.nixlore.dev> <181145.patch.0f3c07d6d749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181145#discussion_r1405186866
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/realmd.nix b/nixos/modules/services/admin/realmd.nix
> @@ -0,0 +1,49 @@
> +{ config, pkgs, lib, ... }:
> +
> +with lib;
> +
> +let

```suggestion
let
  inherit (lib) mkIf mkOption types;
```

Using `with lib;` is not recommended: https://nix.dev/guides/best-practices.html#with-scopes

I recommend you to use this notation instead :)
