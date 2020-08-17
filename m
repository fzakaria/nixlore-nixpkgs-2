From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-gtk-module: init at 0.7.6
Date: Mon, 17 Aug 2020 09:19:20 +0000
Message-ID: <95412.c674765361@nixpkgs.nixlore.dev>
In-Reply-To: <95412@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412#issuecomment-674765361
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar  
> You should be able to override it by setting `PKG_CONFIG_GTK__3_0_LIBDIR = "${placeholder "out"}/lib";`. That is if you use `meson` and `ninja`. (not sure if `cmake` uses the same but Meson is nicer anyway.)

I changed the package to use "meson" and inserting the "PKG_CONFIG_GTK__3_0_LIBDIR" string but it stil tries to install in a wrong store path:

> [0/1] Installing files.
> Installing lib/libappmenu-gtk2-parser.so.0.7 to /nix/store/dypzf6m7zm3v8bjr8fg1mbnn8zzaxh3h-appmenu-gtk-module-0.7.3.2/lib
> Installing lib/libappmenu-gtk3-parser.so.0.7 to /nix/store/dypzf6m7zm3v8bjr8fg1mbnn8zzaxh3h-appmenu-gtk-module-0.7.3.2/lib
> Installing src/gtk-2.0/libappmenu-gtk-module.so to /nix/store/g9pfp91b5syf8qpp5hv8pqwyaca1k0v8-gtk+-2.24.32/lib/gtk-2.0/modules
> Traceback (most recent call last):
>   File "/nix/store/03ynlqzgvwn9ilm798hpps46b4nw4fv0-meson-0.55.0/lib/python3.8/site-packages/mesonbuild/mesonmain.py", line 131, in run
>     return options.run_func(options)
>   File "/nix/store/03ynlqzgvwn9ilm798hpps46b4nw4fv0-meson-0.55.0/lib/python3.8/site-packages/mesonbuild/minstall.py", line 542, in run
>     installer.do_install(datafilename)
>   File "/nix/store/03ynlqzgvwn9ilm798hpps46b4nw4fv0-meson-0.55.0/lib/python3.8/site-packages/mesonbuild/minstall.py", line 362, in do_install
>     self.install_targets(d)
>   File "/nix/store/03ynlqzgvwn9ilm798hpps46b4nw4fv0-meson-0.55.0/lib/python3.8/site-packages/mesonbuild/minstall.py", line 470, in install_targets
>     file_copied = self.do_copyfile(fname, outname, makedirs=(d.dirmaker, outdir))
>   File "/nix/store/03ynlqzgvwn9ilm798hpps46b4nw4fv0-meson-0.55.0/lib/python3.8/site-packages/mesonbuild/minstall.py", line 276, in do_copyfile
>     shutil.copyfile(from_file, to_file)
>   File "/nix/store/fjgnz0xfl04hsblsi4ym5y5akfh6mlmy-python3-3.8.5/lib/python3.8/shutil.py", line 261, in copyfile
>     with open(src, 'rb') as fsrc, open(dst, 'wb') as fdst:
> PermissionError: [Errno 13] Permission denied: '/nix/store/g9pfp91b5syf8qpp5hv8pqwyaca1k0v8-gtk+-2.24.32/lib/gtk-2.0/modules/libappmenu-gtk-module.so'
