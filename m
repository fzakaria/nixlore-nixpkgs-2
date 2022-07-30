From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: selector 'glibc-locales' matches no derivations
Date: Sat, 30 Jul 2022 20:01:47 +0000
Message-ID: <183960.c1200285606@nixpkgs.nixlore.dev>
In-Reply-To: <183960@nixpkgs.nixlore.dev>
References: <183960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183960#issuecomment-1200285606
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you reduce your locale settings down to just ` i18n.defaultLocale = "en_US.utf-8";`, and then do a `nixos-rebuild boot` followed by a reboot, does that fix the issue?

Because you're probably currently booted in the old broken configuration, something that you can verify by checking the contents of `/etc/locale.conf`.

Edit2: `/run/booted-system/etc/locale.conf` rather.

Edit: or you could try booting the even older, but it should have been working generation? before you tried to change your locale settings and things blew up, and then do a `rebuild switch` and go from there.
