From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Locales (LC_MESSAGES) aren't working for certain packages
Date: Tue, 15 Aug 2023 06:56:50 +0000
Message-ID: <249010.c1678502573@nixpkgs.nixlore.dev>
In-Reply-To: <249010@nixpkgs.nixlore.dev>
References: <249010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249010#issuecomment-1678502573
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think normally the locale directory is passed to `gettext` calls via `bindtextdomain()`: https://github.com/shadow-maint/shadow/blob/master/src/su.c#L1008

```
	(void) bindtextdomain (PACKAGE, LOCALEDIR);
```

I see one for `su`, but not for `linux-pam` (but maybe it's well-hidden). I would guess that for Gentoo everything is stored in `/usr/share/locale/fi/LC_MESSAGES/*.mo` and is always visible.
