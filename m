From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: firefox-unwrapped-111.0.1
Date: Tue, 21 Mar 2023 21:15:41 +0000
Message-ID: <222417.c1478590230@nixpkgs.nixlore.dev>
In-Reply-To: <222417@nixpkgs.nixlore.dev>
References: <222417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222417#issuecomment-1478590230
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hash listed in https://archive.mozilla.org/pub/firefox/releases/111.0.1/SHA512SUMS has apparently changed at 16:36 UTC today. The tarball was already available earlier than that, so the release apparently changed later that day.

```
b16c9399a19cb1de2d865a023d54fbe71c23a363ea4d36cd58f41f64f7ad04bc1b9d8a8448943417516e17337e0ee2afd370c29a72b51b0947161f4ffab6935f  source/firefox-111.0.1.source.tar.xz
```

That would also line up with the hash you are seeing.

```
❯ nix hash to-sri --type sha512 b16c9399a19cb1de2d865a023d54fbe71c23a363ea4d36cd58f41f64f7ad04bc1b9d8a8448943417516e17337e0ee2afd370c29a72b51b0947161f4ffab6935f
sha512-sWyTmaGcsd4thloCPVT75xwjo2PqTTbNWPQfZPetBLwbnYqESJQ0F1FuFzN+DuKv03DCmnK1GwlHFh9P+raTXw==
````

In fact, we have the same hash as e.g. [Alpine](https://git.alpinelinux.org/aports/commit/community/firefox?id=c3b887228ebfc6bbe9cce1bfe425d91247fa8201).

Will investigate the change shortly, then update the hash.
