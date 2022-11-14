From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asusctl, supergfxctl: init, add nixos modules
Date: Mon, 14 Nov 2022 21:27:10 +0000
Message-ID: <201081.rc1022081945@nixpkgs.nixlore.dev>
In-Reply-To: <201081.rc1020974132@nixpkgs.nixlore.dev>
References: <201081@nixpkgs.nixlore.dev> <201081.rc1020974132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201081#discussion_r1022081945
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/asusctl.nix b/nixos/modules/services/hardware/asusctl.nix
> @@ -0,0 +1,482 @@
> [...]
> +        Environment = "IS_SERVICE=1";
> +        ExecStartPre = "${pkgs.coreutils}/bin/sleep 2";
> +        ExecStart = "${cfg.package}/bin/asusd";
> +        Restart = "on-failure";
> +        RestartSec = 1;
> +        Type = "dbus";
> +        BusName = "org.asuslinux.Daemon";
> +        SELinuxContext = "system_u:system_r:unconfined_t:s0";

Ok I removed it.
