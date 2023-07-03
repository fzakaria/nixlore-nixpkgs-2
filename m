From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: tighten condition for inhibit_libc=true
Date: Mon, 03 Jul 2023 06:06:48 +0000
Message-ID: <241206.c1617416255@nixpkgs.nixlore.dev>
In-Reply-To: <241206@nixpkgs.nixlore.dev>
References: <241206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241206#issuecomment-1617416255
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why the change is needed? Does it fix anything?

If it does then I suggest update the the description to say so. And maybe comment should hint why it's undesirable for other cases.

`gcc` -> `clang` is only one example where `config` does not change. Another one would be `pkgsCross.gnu64`:

```
nix-repl> pkgsCross.gnu64.stdenv.hostPlatform == stdenv.hostPlatform
false
```

`pkgsCross.gnu64` requires building a new `libc` without reliance on the host `libc`.
