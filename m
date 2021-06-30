From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] realmd: init at 0.17.0
Date: Wed, 30 Jun 2021 00:06:30 +0000
Message-ID: <128464.rc661041523@nixpkgs.nixlore.dev>
In-Reply-To: <128464.patch.2fa36747513a@nixpkgs.nixlore.dev>
References: <128464@nixpkgs.nixlore.dev> <128464.patch.2fa36747513a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128464#discussion_r661041523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/realmd/default.nix b/pkgs/os-specific/linux/realmd/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  preConfigure = ''
> +    # service/Makefile.am expects to find the file "service/realmd-NixOS.conf", which:
> +    # - isn't provided by upstream
> +    # - doesn't make sense in this context and should rather be provided by a module configuring the realmd service
> +    sed -i /DISTRO/d service/Makefile.am
> +    # don't install "/var/cache" and "/var/lib" - this is provided by the service unit at runtime
> +    sed -i '/INSTALL_PROGRAM.\+cachedir/d' service/Makefile.am
> +    sed -i '/INSTALL_PROGRAM.\+localstatedir/d' service/Makefile.am

Can we use a patch or substituteInPlace?
