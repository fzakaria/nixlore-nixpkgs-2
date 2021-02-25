From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plymouth: use bgrt theme
Date: Thu, 25 Feb 2021 21:22:42 +0000
Message-ID: <114000.rc583209721@nixpkgs.nixlore.dev>
In-Reply-To: <114000.rc583148242@nixpkgs.nixlore.dev>
References: <114000@nixpkgs.nixlore.dev> <114000.rc583148242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114000#discussion_r583209721
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/plymouth/default.nix b/pkgs/os-specific/linux/plymouth/default.nix
> @@ -1,64 +1,116 @@
> [...]
>        -e "s#plymouthplugindir=.*#plymouthplugindir=/etc/plymouth/plugins/#" \
>        -e "s#plymouththemedir=.*#plymouththemedir=/etc/plymouth/themes#" \
>        -e "s#plymouthpolicydir=.*#plymouthpolicydir=/etc/plymouth/#" \
> +      -e "s#plymouthconfdir=.*#plymouthconfdir=/etc/plymouth/#" \
>        configure.ac
> +
> +    sed -i "s#%{_localstatedir}/run/plymouth#%{_plymouthruntimedir}#" scripts/plymouth.spec
> +    sed -i "s#plymouthdrundir = .*#plymouthdrundir = \$(plymouthruntimedir)#" src/Makefile.am

Did the `TMPDIR` hack :+1:
