From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] util-linux: honor systemdSupport
Date: Mon, 11 Apr 2022 22:30:26 +0000
Message-ID: <161015.rc847792068@nixpkgs.nixlore.dev>
In-Reply-To: <161015.patch.dacbee21829c@nixpkgs.nixlore.dev>
References: <161015@nixpkgs.nixlore.dev> <161015.patch.dacbee21829c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161015#discussion_r847792068
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/util-linux/default.nix b/pkgs/os-specific/linux/util-linux/default.nix
> @@ -1,5 +1,7 @@
>  { lib, stdenv, fetchurl, pkg-config, zlib, shadow, libcap_ng
> -, ncurses ? null, pam, systemd ? null
> +, ncurses ? null, pam
> +, systemd
> +, systemdSupport ? systemd!=null && stdenv.isLinux

```suggestion
, systemdSupport ? stdenv.isLinux
```
systemd is only null if the end user overwrites it to that and overwriting packages to null breaks things. It is fine to remove this and the only valid use right now it bootstrapping since we don't have all packages there. I don't think this package is used for bootstrapping so we can also remove the ncurses null shenanigans.
