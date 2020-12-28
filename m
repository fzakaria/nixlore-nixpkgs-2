From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion: can't be unpacked/built on macOS because of filenames
Date: Mon, 28 Dec 2020 09:52:02 +0000
Message-ID: <107768.c751655041@nixpkgs.nixlore.dev>
In-Reply-To: <107768@nixpkgs.nixlore.dev>
References: <107768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107768#issuecomment-751655041
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's worth noting that neither ZIP or TAR are encoding aware in terms of their file names - they operate on byte level.

If I take a look at TAR archive, the file name is encoded as follows.

```
00170c00: 6261 7368 2d63 6f6d 706c 6574 696f 6e2d  bash-completion-
00170c10: 322e 3131 2f74 6573 742f 6669 7874 7572  2.11/test/fixtur
00170c20: 6573 2f5f 6765 745f 6377 6f72 642f c3a4  es/_get_cword/..
00170c30: c3a4 c3a4 c3a4 c2a7                      ........
```

This is a valid encoding for `äääç§` in UTF-8.

On usual Linux filesystems, file names are just bytes, there is no particular encoding necessary (by convention file names are usually UTF-8, but that's just a convention not enforced by anything), so the bytes are directly copied as is, and everything works.

Meanwhile, APFS uses UTF-8 for file names, so there is a possibility that `tar` is trying to interpret file names as some encoding that isn't UTF-8 which corrupts UTF-8 file name.
