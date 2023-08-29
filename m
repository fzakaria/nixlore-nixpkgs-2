From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsMusl.ghostscript
Date: Tue, 29 Aug 2023 19:56:01 +0000
Message-ID: <252149.c1698045117@nixpkgs.nixlore.dev>
In-Reply-To: <252149@nixpkgs.nixlore.dev>
References: <252149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252149#issuecomment-1698045117
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My theory here is that the

```
#define sprintf sprintf
```

in `mkromfs.c` is being undefined by the bank of `#undef`s in fortify-headers' `stdio.h` before the `DO_NOT_USE_SPRINTF` at the end of ghostscript's `stdio_.h` is reached.

fortify-headers is presumably doing the `#undef`s to avoid being misdirected in its function hijacking. The solution might be to instead find a way of stashing and restoring any such definitions after the fortified functions.

What ghostscript are trying to achieve using their shenanigans god knows.
