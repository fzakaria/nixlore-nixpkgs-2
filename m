From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnucash: Getting quotes is broken in 22.05
Date: Mon, 06 Jun 2022 06:15:26 +0000
Message-ID: <176230.c1147086933@nixpkgs.nixlore.dev>
In-Reply-To: <176230@nixpkgs.nixlore.dev>
References: <176230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176230#issuecomment-1147086933
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this on my machine from nixpkgs/master, so it's not a 22.05 problem.

```
$ nixos-version 
20.03.3330.1db42b7fe38 (Markhor)

$ nix-channel --list
nixpkgs https://nixos.org/channels/nixos-21.11
unstable https://nixos.org/channels/nixpkgs-unstable
```

Interestingly, when I backport GnuCash's derivation from nixpkgs/master back to a known-good commit (7b74a76d9b8d6dfc097a6578e3f3999392d7cfad), things appear ok. I'll continue digging.
