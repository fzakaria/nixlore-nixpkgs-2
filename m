From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: selector 'glibc-locales' matches no derivations
Date: Sat, 30 Jul 2022 21:10:58 +0000
Message-ID: <183960.c1200294889@nixpkgs.nixlore.dev>
In-Reply-To: <183960@nixpkgs.nixlore.dev>
References: <183960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183960#issuecomment-1200294889
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I should have probably specified with `-f` as `error: selector 'glibc-locales' matches no derivations` is probably printed by some child process.

Anyway, if `/nix/store/ch13s2s8lndcfgqanr01342x31w02ba7-glibc-locales-2.33-123/lib/locale/locale-archive` exists, I don't really see what the issue here could be.

The only thing that comes to mind is that this is caused by something like the activation script doing a `systemctl daemon-reload` or similar, and that the service manager (or similar) still references the old broken environment from when you booted. But I don't recognise the error message.

If you reboot now, as you noted, your current locale.conf looks good, and so you'd think that things should™ work.
