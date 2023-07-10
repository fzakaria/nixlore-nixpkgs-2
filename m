From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oddjob: init at 0.34.7
Date: Mon, 10 Jul 2023 02:54:45 +0000
Message-ID: <241974.rc1257663518@nixpkgs.nixlore.dev>
In-Reply-To: <241974.rc1256466737@nixpkgs.nixlore.dev>
References: <241974@nixpkgs.nixlore.dev> <241974.rc1256466737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241974#discussion_r1257663518
X-GitHub-Login: SohamG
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

Toggle it in nixos options. I thought by disabling the generated service I can have full control over it in Nix and can set the correct path to the executable and have it tied to the `options.services.oddjobd.enable` option.
