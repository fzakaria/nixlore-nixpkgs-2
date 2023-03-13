From: "barryfm" <barryfm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librsvg seems to override other gdk-pixbuf loaders
Date: Mon, 13 Mar 2023 23:17:20 +0000
Message-ID: <221017.c1467108793@nixpkgs.nixlore.dev>
In-Reply-To: <221017@nixpkgs.nixlore.dev>
References: <221017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221017#issuecomment-1467108793
X-GitHub-Login: barryfm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems /etc/set-environment sets up `GDK_PIXBUF_MODULE_FILE` to a properly generated  `/nix/store/qq618cwqfs0v81lin9l26c0pfccphw49-gdk-pixbuf-loaders.cache`.

But `gnome-terminal` and `gnome-console` override the environment variable
and use `/nix/store/9vn32f9zhg0v5qkxvb09bkznrkdjv6lw-librsvg-2.55.1/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache` in their executables.

But if I use `foot` or `xterm` I get the proper `GDK_PIXBUF_MODULE_FILE` setup.

Could `librsvg` and all the packages that explicitlly do: `wrapProgram ... --set GDK_PIXBUF_MODULE_FILE "${librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache"` be fixed.

I don't think what plugins to `gdk-pixbuf` are available is something that a package should limit.  Even in a pure environment, the selection of paths should be inclusive of all the plugins added to the environment or explicitly an input to any of the packages in that environment.
