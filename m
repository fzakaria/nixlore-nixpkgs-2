From: "hcur" <hcur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warpd: init at 1.3.2
Date: Fri, 15 Jul 2022 23:20:18 +0000
Message-ID: <181300.rc922573233@nixpkgs.nixlore.dev>
In-Reply-To: <181300.rc922537216@nixpkgs.nixlore.dev>
References: <181300@nixpkgs.nixlore.dev> <181300.rc922537216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181300#discussion_r922573233
X-GitHub-Login: hcur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/warpd/default.nix b/pkgs/applications/misc/warpd/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace 'install -m644 warpd.1.gz $(DESTDIR)$(PREFIX)/share/man/man1' 'install -D -m644 warpd.1.gz -t $(DESTDIR)$(PREFIX)/share/man/man1'
> +
> +    substituteInPlace Makefile \
> +      --replace 'install -m755 bin/warpd $(DESTDIR)$(PREFIX)/bin/' 'install -D -m755 bin/warpd -t $(DESTDIR)$(PREFIX)/bin/'
> +  '';

This by itself won't build---investigating `install`'s man page, -D doesn't build the last directory unless `-t` is passed too:

       -D     create all leading components of DEST except the last, or
              all components of --target-directory, then copy SOURCE to
              DEST

so I added a bit in the commit to replace the install paths with a `-t` prefix, being careful not to replace them throughout every occurrence in the Makefile :)
