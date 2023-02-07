From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: obey system's networking.proxy settings.
Date: Tue, 07 Feb 2023 02:32:11 +0000
Message-ID: <207896.rc1098112972@nixpkgs.nixlore.dev>
In-Reply-To: <207896.patch.c3fb7fd46efb@nixpkgs.nixlore.dev>
References: <207896@nixpkgs.nixlore.dev> <207896.patch.c3fb7fd46efb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207896#discussion_r1098112972
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -61,12 +61,11 @@ in {
>          pkgs.procps     # for collecting running services (opt-in feature)
>          pkgs.glibc      # for `getent` to look up user shells
>        ];
> -      serviceConfig.Environment = [
> -        "PORT=${toString cfg.port}"
> -        ''"FLAGS=--tun ${lib.escapeShellArg cfg.interfaceName}"''
> -      ] ++ (lib.optionals (cfg.permitCertUid != null) [

Why the condition is removed?
