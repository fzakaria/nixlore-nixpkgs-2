From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Sat, 23 Jul 2022 04:48:17 +0000
Message-ID: <169116.rc928077516@nixpkgs.nixlore.dev>
In-Reply-To: <169116.patch.3cb9534df649@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.patch.3cb9534df649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r928077516
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -1982,6 +1988,62 @@ in
> [...]
> +      systemd.targets.network-online.before = [ "initrd.target" ];
> +      # initrd is minimal enough that we probably want networking in
> +      # the emergency environment.
> +      systemd.targets.network-online.wantedBy = [ "initrd.target" "emergency.target" ];
> +      systemd.targets.network.wantedBy = ["emergency.target"];
> +
> +      systemd.contents = {
> +        "/etc/systemd/networkd.conf" = renderConfig config.boot.initrd.systemd.network.config;

I split this between the stage 1 and 2 configs before I had the environment.etc commit. I should probably re-unify them in the commonConfig.
