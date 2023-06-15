From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plymouth: unstable-2021-10-18 -> unstable-2023-06-05
Date: Thu, 15 Jun 2023 13:55:03 +0000
Message-ID: <237908.rc1231057586@nixpkgs.nixlore.dev>
In-Reply-To: <237908.rc1231030470@nixpkgs.nixlore.dev>
References: <237908@nixpkgs.nixlore.dev> <237908.rc1231030470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237908#discussion_r1231057586
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/plymouth/default.nix b/pkgs/os-specific/linux/plymouth/default.nix
> @@ -1,102 +1,120 @@
> [...]
>  
> +  # HACK: We want to install configuration files to $out/etc
> +  # but Plymouth should read them from /etc on a NixOS system.
> +  # With autotools, it was possible to override Make variables
> +  # at install time but Meson does not support this
> +  # so we need to convince it to install all files to a temporary
> +  # location using DESTDIR and then move it to proper one in postInstall.
> +  env.DESTDIR = "${placeholder "out"}/dest";

There is not a good way, no (it's hard-coded as a compiler define and catted to harcoded strings). This snippet was also copied from GDM and makes Plymouth behave as expected by default (load `/etc` instead of `$out/etc`, like most stuff in nixpkgs). Even if we did override stuff on the CLI (which would require custom patching), is there a specific concern with doing this?

I'm not sure I see why this line specifically has to do with passing stuff to CLI
