From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacman: 5.2.2 -> 6.0.1
Date: Wed, 24 Aug 2022 00:55:48 +0000
Message-ID: <188038.rc953221101@nixpkgs.nixlore.dev>
In-Reply-To: <188038.rc953216013@nixpkgs.nixlore.dev>
References: <188038@nixpkgs.nixlore.dev> <188038.rc953216013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188038#discussion_r953221101
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/pacman/default.nix b/pkgs/tools/package-management/pacman/default.nix
> @@ -1,40 +1,86 @@
> [...]
> +  '';
>  
> -  postFixup = ''
> -    substituteInPlace $out/bin/repo-add \
> -      --replace bsdtar "${libarchive}/bin/bsdtar"
> +  mesonFlags = [
> +    "--sysconfdir=/etc"
> +    "--localstatedir=/var"

According to https://github.com/NixOS/nixpkgs/pull/161115:

> It takes some patching of meson.build to have the same behaviour as pacman 5.x : configure the tools to use /etc and /var by default but install files under $out/etc and $out/var.
