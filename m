From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] powerdns, pdns-recursor: find config in /etc by default
Date: Sun, 26 Feb 2023 01:22:22 +0000
Message-ID: <218280.rc1118002768@nixpkgs.nixlore.dev>
In-Reply-To: <218280.patch.dd481f2ee3bc@nixpkgs.nixlore.dev>
References: <218280@nixpkgs.nixlore.dev> <218280.patch.dd481f2ee3bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218280#discussion_r1118002768
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/pdns-recursor/default.nix b/pkgs/servers/dns/pdns-recursor/default.nix
> @@ -21,8 +21,11 @@ stdenv.mkDerivation rec {
>    configureFlags = [
>      "--enable-reproducible"
>      "--enable-systemd"
> +    "sysconfdir=/etc/powerdns-recursor"

Why not just `/etc`, to align with upstream default.
