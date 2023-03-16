From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Thu, 16 Mar 2023 02:01:20 +0000
Message-ID: <169116.rc1137999387@nixpkgs.nixlore.dev>
In-Reply-To: <169116.patch.834ec135ce71@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.patch.834ec135ce71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1137999387
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-openvpn.nix b/nixos/modules/system/boot/initrd-openvpn.nix
> @@ -71,6 +78,15 @@ in
> [...]
>        openvpn /etc/initrd.ovpn &
>      '';
> +
> +    boot.initrd.systemd.services.openvpn = {
> +      wantedBy = ["initrd.target"];
> +      path = [pkgs.iproute2];
> +      after = ["network.target" "initrd-nixos-copy-secrets.service"];
> +      serviceConfig.ExecStartPre = "/bin/mkdir /tmp";

This will need to be changed once staging reaches master because of https://github.com/NixOS/nixpkgs/pull/216826/files#diff-68fef76b66b99ee77baba62969a434c1f912c2fcf8765bfc884b7aa5b0e70d35R375
