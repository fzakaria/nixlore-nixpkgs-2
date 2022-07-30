From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n: don't build all supportedLocales by default
Date: Sat, 30 Jul 2022 19:11:39 +0000
Message-ID: <177318.c1200279204@nixpkgs.nixlore.dev>
In-Reply-To: <177318@nixpkgs.nixlore.dev>
References: <177318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177318#issuecomment-1200279204
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin I don't think that's actually caused by this.

From some limited testing, it seems that if your current configured locales don't match the new supported locales reliably triggers those warnings.

A situation likes this can naturally occur if you're removing a locale from your `extraLocaleSettings`, e.g. I can trigger it by removing my `LC_TIME=en_DK.UTF-8` (the only location where I reference this specific locale), and then do a `rebuild switch`.

This happens (I think) because my current shell sessions still exports the, now old, `LC_TIME`.

Edit: though, actually, that's just the warnings, not the error...
Edit2+: yeah, that's probably just a misconfigured locale, `en_AT.UTF-8` isn't included with glibc.

Also:
```
 - channels(tmn): `"nixos-22.05-22.05.1806.e732e1fdbf7"`
 - channels(root): `"nixos-21.11.337967.573603b7fdb"`
```
This wasn't ever backported was it?
