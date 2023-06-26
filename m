From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] powerdns, pdns-recursor: find config in /etc by default
Date: Mon, 26 Jun 2023 16:28:53 +0000
Message-ID: <218280.rc1242456468@nixpkgs.nixlore.dev>
In-Reply-To: <218280.rc1118002768@nixpkgs.nixlore.dev>
References: <218280@nixpkgs.nixlore.dev> <218280.rc1118002768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218280#discussion_r1242456468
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

Partly, especially that we've (properly) renamed `powerdns` to `pdns` now, so at least `sysconfdir=/etc/powerdns` should be `sysconfdir=/etc/pdns`.
