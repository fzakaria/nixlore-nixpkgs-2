From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] realmd: init
Date: Sat, 25 Nov 2023 18:38:24 +0000
Message-ID: <181145.rc1405197635@nixpkgs.nixlore.dev>
In-Reply-To: <181145.patch.0f3c07d6d749@nixpkgs.nixlore.dev>
References: <181145@nixpkgs.nixlore.dev> <181145.patch.0f3c07d6d749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181145#discussion_r1405197635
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
> +  pkg = pkgs.realmd;

Looks like `pkg` is unused here.

If you want to dynamically pass the realmd package into the realmd NixOS module, you can add this instead:

```nix
package = mkPackageOptionMD pkgs "realmd" {};
```

Then use it later in the ExecStart:

```nix
serviceConfig = {
  Type = "dbus";
  BusName = "org.freedesktop.realmd";
  ExecStart = "${cfg.package}/libexec/realmd";
};
```

What do you think?
