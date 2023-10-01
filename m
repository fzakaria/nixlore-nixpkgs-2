From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add boot.initrd.unl0kr
Date: Sun, 01 Oct 2023 01:45:59 +0000
Message-ID: <218441.rc1342039932@nixpkgs.nixlore.dev>
In-Reply-To: <218441.patch.69e24a579c9a@nixpkgs.nixlore.dev>
References: <218441@nixpkgs.nixlore.dev> <218441.patch.69e24a579c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218441#discussion_r1342039932
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/unl0kr.nix b/nixos/modules/system/boot/unl0kr.nix
> @@ -0,0 +1,91 @@
> +{ config, lib, pkgs, utils, ... }:
> +
> +with lib;
> +

```suggestion
```

Minor nit, but having a `with` with such a wide scope should be avoided... It makes it harder down the line to reason where things come from, especially for newcomers. (Though less so when only a single `with` is at play...)

Whether you always use `lib.___`  or use `inherit (lib) ___` in the following `let` block is up to your preferences I guess.
