From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/multipath: add module for multipath-tools package
Date: Mon, 04 Oct 2021 18:38:32 +0000
Message-ID: <139833.rc721621598@nixpkgs.nixlore.dev>
In-Reply-To: <139833.patch.121cfd1998e5@nixpkgs.nixlore.dev>
References: <139833@nixpkgs.nixlore.dev> <139833.patch.121cfd1998e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139833#discussion_r721621598
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/multipath.nix b/nixos/modules/services/networking/multipath.nix
> @@ -0,0 +1,575 @@
> [...]
> +
> +    # We do not have systemd in stage-1 boot so must invoke `multipathd`
> +    # with the `-1` argument which disables systemd calls. Invoke `multipath`
> +    # to display the multipath mappings in the output of `journalctl -b`.
> +    boot.initrd.kernelModules = [ "dm-multipath" "dm-service-time" ];
> +    boot.initrd.secrets = {
> +      "/etc/multipath/wwids" = "/etc/multipath/wwids";
> +    };

I don't think this is appropriate for a module in NixOS.

1. NixOS secrets have somewhat undefined semantics around what exactly the initrd contains
1. This is probably assuming that the disk you're using multipath for is `/` or `/nix` or some other critical-for-boot mount point, but that isn't necessarily true.
1. The security properties of initrd secrets are perhaps not well defined, and mistaken configuration of `/boot` could reveal important secrets. Indeed, some bootloaders actually *require* placing the "secrets" in the store:

```
Failed assertions:
- boot.loader.initrd.secrets values must be unquoted paths when
using a bootloader that doesn't natively support initrd
secrets, e.g.:

  boot.initrd.secrets = {
    "/etc/secret" = /path/to/secret;
  };

Note that this will result in all secrets being stored
world-readable in the Nix store!
```

Instead of actually writing this configuration in this module, it would probably be better to write documentation about this module and suggest using boot.initrd.secrets in the situations it is necessary.
