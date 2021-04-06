From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmlint: darwin.support
Date: Tue, 06 Apr 2021 12:09:09 +0000
Message-ID: <118461.c814068549@nixpkgs.nixlore.dev>
In-Reply-To: <118461@nixpkgs.nixlore.dev>
References: <118461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118461#issuecomment-814068549
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a timestamp in the rmlint binary that's causing the impurity:

```diff
 00030c30: 6d70 696c 6564 3a20 2573 2061 7420 5b25  mpiled: %s at [%
 00030c40: 735d 2022 2573 2220 2872 6576 2025 7329  s] "%s" (rev %s)
 00030c50: 0a00 322e 3130 2e31 0041 7072 2020 3620  ..2.10.1.Apr  6
-00030c60: 3230 3231 0031 333a 3538 3a33 3000 4c75  2021.13:58:30.Lu
+00030c60: 3230 3231 0031 333a 3538 3a35 3400 4c75  2021.13:58:54.Lu
 00030c70: 6469 6372 6f75 7320 4c65 6d75 7200 756e  dicrous Lemur.un
 00030c80: 6b6e 6f77 6e00 6d6f 756e 7473 0066 6965  known.mounts.fie
 00030c90: 6d61 7000 7368 6135 3132 0062 6967 6669  map.sha512.bigfi
```

But curiously, `share/man/man1/rmlint.1.gz` also differs between builds, though they uncompress to the same data:

```diff
-00000000: 1f8b 0808 eb4c 6c60 0003 726d 6c69 6e74  .....Ll`..rmlint
+00000000: 1f8b 0808 004d 6c60 0003 726d 6c69 6e74  .....Ml`..rmlint
 00000010: 2e31 00a4 5bf9 731b b777 ff7d ff0a 94df  .1..[.s..w.}....
 00000020: b423 4d25 da52 6237 55c7 3395 2dd9 5663  .#M%.Rb7U.3.-.Vc
 00000030: 1d23 d2f1 784c 3703 ee82 24a2 bdb2 d815  .#..xL7...$.....
```

Some gzip header flags maybe? I'm no expert.

edit: I built this several times while debugging, but never saw the build itself fail. This is on Big Sur, x86_64.

edit: It looks like gzip also encodes a timestamp in the header, but surely we must have some way of dealing with this in Nix? https://en.wikipedia.org/wiki/Gzip#File_format

edit: We apparently have a setup hook that sets the `GZIP` env var, and I guess that's ignored in this case. Somehow, the build needs to do `gzip -n`: https://github.com/NixOS/nixpkgs/pull/86493/files
