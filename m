From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: change fallback dns servers
Date: Thu, 02 Jul 2020 16:14:30 +0000
Message-ID: <92061.rc449126908@nixpkgs.nixlore.dev>
In-Reply-To: <92061.patch.ab2d27e92a4e@nixpkgs.nixlore.dev>
References: <92061@nixpkgs.nixlore.dev> <92061.patch.ab2d27e92a4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92061#discussion_r449126908
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -170,8 +170,22 @@ in stdenv.mkDerivation {
> [...]
> +      "8.8.8.8"
> +      "2606:4700:4700::1111"
> +      "2620:fe::10"
> +      "2001:4860:4860::8888"
> +    ];
> +  in ''
>      mesonFlagsArray+=(-Dntp-servers="0.nixos.pool.ntp.org 1.nixos.pool.ntp.org 2.nixos.pool.ntp.org 3.nixos.pool.ntp.org")
> +    mesonFlagsArray+=("-Ddns-servers=${toString defaultDnsServers}")

It does not change much actually... But it is probably good to have had a discussion about it.
By default nixos does not use systemd-resolved btw.
