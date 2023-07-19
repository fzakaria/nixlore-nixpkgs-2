From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oddjob: init at 0.34.7
Date: Wed, 19 Jul 2023 13:06:51 +0000
Message-ID: <241974.rc1268048657@nixpkgs.nixlore.dev>
In-Reply-To: <241974.rc1256466737@nixpkgs.nixlore.dev>
References: <241974@nixpkgs.nixlore.dev> <241974.rc1256466737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241974#discussion_r1268048657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/oddjob/default.nix b/pkgs/os-specific/linux/oddjob/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  '';
> +
> +  configureFlags = [
> +    "--prefix=${placeholder "out"}"
> +    "--sysconfdir=${placeholder "out"}/etc"
> +    "--with-selinux-acls=no"
> +    "--with-selinux-labels=no"
> +    "--disable-systemd"

Either we patch the generated service file or only replace parts of it which nix does automatically by creating a drop in. upstream does not have to much in their service file https://pagure.io/oddjob/blob/master/f/scripts/oddjobd.service.in and half of it is either useless or wrong with nixos.
