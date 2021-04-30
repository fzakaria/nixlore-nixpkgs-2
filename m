From: "axb21" <axb21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Fri, 30 Apr 2021 01:22:16 +0000
Message-ID: <93327.c829732690@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-829732690
X-GitHub-Login: axb21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A final point worth noting: fundamentally, nix works with derivation hashes and not version numbers because version numbers don't really mean all that much.

I mean, I get the points being made in this thread, but this above simply is not true. It's just not, and I wish people would stop saying it. Human beings can read and remember version numbers, but they cannot read and remember derivation hashes. Most of us can't, anyway. And since that's largely true, that is a meaning that version numbers have that derivation hashes lack. You may personally choose to ignore or downplay that meaning, but your choice does not mean it isn't there.

When I run this:
```bash
me@machine:~$ ls -1 /nix/store/*drv | perl -ne '($h,$p,$v) = m|/nix/store/([^\-]+?)\-(.*?)\-([0-9\.]+).drv|; print "$p version $v: $h\n" if $h' | head -5
```

I get this output:
```
hxt-unicode version 9.0.2.4: 000406sq23a5grwyaz2aiyk8n1jj73fv
python3.8-idna version 2.10: 00126z5icidi5fsla0lpb5clxmy30jr7
valgrind version 3.16.1: 0022ahvxd56v75xby9ygxvyrfiwfpgvm
autoconf version 2.69: 002dywnjxm4m857ni8wmvrz7d2xy4lx4
python3.8-pylama version 7.7.1: 007x7siimzjaf01wajn624sa0xbki4s7
```

How is that not already partway there? Run some variation of this in a big `/nix/store` to build up a lookup table and write a tool that uses it to do the required mapping? There are 11394 lines output from this when I run it on my own computer without `head` limiting it.

I also poked through approximately 100 packages in `nixpkgs`, ranging from `dash` to `calibre-web` to a bunch of fonts, and *every single one of them* had a `version` string in `default.nix`. Not the nix way? Come on, it's right there!
