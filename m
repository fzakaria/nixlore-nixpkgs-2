From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spike: move test to installCheck phase
Date: Mon, 27 Dec 2021 12:47:46 +0000
Message-ID: <143832.c1001553370@nixpkgs.nixlore.dev>
In-Reply-To: <143832@nixpkgs.nixlore.dev>
References: <143832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143832#issuecomment-1001553370
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bit:

```nix
let
  riscvPkgs = import ../../../.. { crossSystem = lib.systems.examples.riscv64-embedded; };
in
  # ...
```

Breaks completely in pure evaluation mode, because it doesn't pass `localSystem` and `builtins.currentSystem` is unavailable, rendering the spike package unusable for, e.g., flakes users unless `--impure` is turned on.

Any idea on how we should be fixing this? Depending on `pkgsCross.riscv64-embedded.{riscv-pk,hello}` is an idea, but this is the first time I've ever encountered something like this.
