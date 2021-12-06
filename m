From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: using magic-wormhole gives "ZIP does not support timestamps before 1980"
Date: Mon, 06 Dec 2021 19:13:58 +0000
Message-ID: <147840.c987097251@nixpkgs.nixlore.dev>
In-Reply-To: <147840@nixpkgs.nixlore.dev>
References: <147840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147840#issuecomment-987097251
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try it with a nix-created directory which will typically have a unix-epoch (1970) mtime. Zip files use msdos dates which start at 1980. Here's a better reproducer:

```
$ nix-build -A magic-wormhole
$ ./result/bin/wormhole send ./result/bin/
```

This is certainly annoying but seems to be working as intended. Perhaps ask upstream for a `.tar.gz` option?
