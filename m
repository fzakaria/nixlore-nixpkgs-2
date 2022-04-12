From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] util-linux: honor systemdSupport
Date: Tue, 12 Apr 2022 02:49:37 +0000
Message-ID: <161015.rc847896345@nixpkgs.nixlore.dev>
In-Reply-To: <161015.rc847792068@nixpkgs.nixlore.dev>
References: <161015@nixpkgs.nixlore.dev> <161015.rc847792068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161015#discussion_r847896345
X-GitHub-Login: ghost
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

Unfortunately `all-packages.nix` overwrites it to `null`.

I will fix that too.
