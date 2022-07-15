From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warpd: init at 1.3.2
Date: Fri, 15 Jul 2022 21:48:27 +0000
Message-ID: <181300.rc922537216@nixpkgs.nixlore.dev>
In-Reply-To: <181300.patch.30508465d5aa@nixpkgs.nixlore.dev>
References: <181300@nixpkgs.nixlore.dev> <181300.patch.30508465d5aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181300#discussion_r922537216
X-GitHub-Login: azahi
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

Something like this would've been sufficient :^)

```suggestion
  postPatch = ''
    substituteInPlace Makefile \
      --replace '-m644' '-Dm644' \
      --replace '-m755' '-Dm755'
  '';
```
