From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] unbound refactor the unit & add systemd support
Date: Sat, 27 Mar 2021 20:34:51 +0000
Message-ID: <101218.rc602789178@nixpkgs.nixlore.dev>
In-Reply-To: <101218.patch.5903ea539513@nixpkgs.nixlore.dev>
References: <101218@nixpkgs.nixlore.dev> <101218.patch.5903ea539513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101218#discussion_r602789178
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -106,43 +135,85 @@ in
> [...]
> +        User = "unbound";
> +        Group = lib.mkIf (cfg.localControlSocketPath != null) (lib.mkDefault "unbound");
> +
> +        MemoryDenyWriteExecute = true;
> +        NoNewPrivileges = true;
>          PrivateDevices = true;
> -        Restart = "always";
> -        RestartSec = "5s";

Why removed?
`unbound` could crash (it happens) or just being started too slow that `systemd` marks the service as failed
