From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plymouth: unstable-2021-10-18 -> unstable-2023-06-05
Date: Thu, 15 Jun 2023 11:22:27 +0000
Message-ID: <237908.rc1230860784@nixpkgs.nixlore.dev>
In-Reply-To: <237908.patch.5220b6e2e03e@nixpkgs.nixlore.dev>
References: <237908@nixpkgs.nixlore.dev> <237908.patch.5220b6e2e03e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237908#discussion_r1230860784
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/plymouth/default.nix b/pkgs/os-specific/linux/plymouth/default.nix
> @@ -1,102 +1,112 @@
> [...]
>  
> +  # HACK: We want to install configuration files to $out/etc
> +  # but GDM should read them from /etc on a NixOS system.
> +  # With autotools, it was possible to override Make variables
> +  # at install time but Meson does not support this
> +  # so we need to convince it to install all files to a temporary
> +  # location using DESTDIR and then move it to proper one in postInstall.
> +  DESTDIR = "${placeholder "out"}/dest";

Should probably be `env.DESTDIR` now (structured-attrs).
