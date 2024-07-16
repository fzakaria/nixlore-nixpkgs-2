From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vsmartcard-vpcd, vsmartcard-pcsc-relay: init at 0.9-unstable-2025-01-25, nixos/vsmartcard-vpcd: init
Date: Tue, 16 Jul 2024 14:27:28 +0000
Message-ID: <194957.rc1679521262@nixpkgs.nixlore.dev>
In-Reply-To: <194957.patch.94a66f9416b8@nixpkgs.nixlore.dev>
References: <194957@nixpkgs.nixlore.dev> <194957.patch.94a66f9416b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194957#discussion_r1679521262
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/vsmartcard-vpcd.nix b/nixos/modules/services/development/vsmartcard-vpcd.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    services.pcscd.readerConfigs = [ ''
> +      FRIENDLYNAME "Virtual PCD"
> +      DEVICENAME   ${cfg.hostname}:0x${lib.toHexString cfg.port}
> +      LIBPATH      ${pkgs.vsmartcard-vpcd}/var/lib/pcsc/drivers/serial/libifdvpcd.so
> +      CHANNELID    0x${lib.toHexString cfg.port}''
> +    ];

```suggestion
      CHANNELID    0x${lib.toHexString cfg.port}
    '' ];
```
