From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add updater script for `xorg.*` packages
Date: Mon, 23 Jan 2023 15:44:46 +0000
Message-ID: <207978.c1400565066@nixpkgs.nixlore.dev>
In-Reply-To: <207978@nixpkgs.nixlore.dev>
References: <207978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207978#issuecomment-1400565066
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The autogeneration script injects questionable and outdated things like hardeningDisable = [ "bindnow" "relro" ];. I don't think it's relevant for most packages (or any at all).
>
> personally i like the autogeneration script

If we are to keep it it would be nice to have an update script for its packages. It looks like our existing scripts assume 1-to-1 mapping of `.nix`<->package.

> > The autogeneration script injects questionable and outdated things like hardeningDisable = [ "bindnow" "relro" ];. I don't think it's relevant for most packages (or any at all).
>
> [27b9f5d](https://github.com/NixOS/nixpkgs/commit/27b9f5d65ee452c9a1a49a2e245b2a45ee1d65ab)
>
> > Breaks the module system at runtime otherwise.

Do you know the details of it? What module system is it talking about: Mesa's, Xorg's or something else? I would like to poke at the details to narrow it down to really affected programs.

The only time I saw problems with any of that is non-inline IFUNC resolvers: https://bugs.gentoo.org/788625#c9. Anything else has a high chance of being a genuine bug.

I don't see any reason to apply it to, say, `xorg.xset`.
