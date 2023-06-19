From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: 0.21.1 -> 0.22
Date: Mon, 19 Jun 2023 12:26:30 +0000
Message-ID: <238522.c1597097380@nixpkgs.nixlore.dev>
In-Reply-To: <238522@nixpkgs.nixlore.dev>
References: <238522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238522#issuecomment-1597097380
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the configure logs, it tries to link `-lintl`, which should have the symbol. I ran `nm` on 0.22 and 0.21.1.

This is what I get on gettext 0.21.1.

```console
$ nm -m libintl.8.dylib | rg bindtextdomain
000000000000d1a8 (__TEXT,__text) external _bindtextdomain
0000000000007414 (__TEXT,__text) external _libintl_bindtextdomain
```

This is gettext 0.22.

```console
$ nm -m libintl.8.dylib | rg bindtextdomain
000000000000bc88 (__TEXT,__text) non-external (was a private external) _bindtextdomain
0000000000006b2c (__TEXT,__text) external _libintl_bindtextdomain
```

It looks like the symbol was switched to private. Huh.
