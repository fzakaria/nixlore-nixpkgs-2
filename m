From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Locales (LC_MESSAGES) aren't working for certain packages
Date: Tue, 15 Aug 2023 08:13:49 +0000
Message-ID: <249010.c1678571630@nixpkgs.nixlore.dev>
In-Reply-To: <249010@nixpkgs.nixlore.dev>
References: <249010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249010#issuecomment-1678571630
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a random example of a library that does call `bindtextdomain()` at init is `gnutls`: https://github.com/gnutls/gnutls/blob/master/lib/global.c#L269

```
#ifdef HAVE_DCGETTEXT
	bindtextdomain(PACKAGE, LOCALEDIR);
#endif
```

I think `linux-pam` should adapt the same approach.
