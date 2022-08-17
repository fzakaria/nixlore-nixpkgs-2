From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/bootstrap-files: add mipsel-linux (mips32)
Date: Wed, 17 Aug 2022 19:15:01 +0000
Message-ID: <183487.c1218396232@nixpkgs.nixlore.dev>
In-Reply-To: <183487@nixpkgs.nixlore.dev>
References: <183487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183487#issuecomment-1218396232
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you so much!  If you have time to do the same for #185182 I would appreciate it.

> Let me know if this can be merged :)

Yes, it is ready to merge.

From an empty `/nix/store`, the following command got past the unpacking-the-bootstrap-files step:

```
nix build \
  -f . \
  -L hello \
  --arg localSystem '(import ./lib).systems.examples.mipsel-linux-gnu' \
  --system mipsel-linux \
  --option filter-syscalls false
```
