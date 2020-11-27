From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorandr: Install manpage
Date: Fri, 27 Nov 2020 14:57:34 +0000
Message-ID: <105142.rc531647369@nixpkgs.nixlore.dev>
In-Reply-To: <105142.rc531615207@nixpkgs.nixlore.dev>
References: <105142@nixpkgs.nixlore.dev> <105142.rc531615207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105142#discussion_r531647369
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/autorandr/default.nix b/pkgs/tools/misc/autorandr/default.nix
> @@ -29,6 +29,8 @@ in
>  
>        make install TARGETS='autostart_config' PREFIX=$out DESTDIR=$out
>  
> +      make install TARGETS='manpage' PREFIX=$out

It's not necessary, because the upstream Makefile places it already to the correct location. If, for example, upstream adds another man page later, this `make install` will install it automatically. If we used `installManPage`, we would have to modify the derivation to install the new page.
