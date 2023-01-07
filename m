From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aarch64: enable rebootstrap, upgrade to gcc11
Date: Sat, 07 Jan 2023 13:54:12 +0000
Message-ID: <209462.c1374489376@nixpkgs.nixlore.dev>
In-Reply-To: <209462@nixpkgs.nixlore.dev>
References: <209462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209462#issuecomment-1374489376
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It also might actually make pulling in patches as derivations slightly more significant: `curl` gets pulled in for the similar reason.

No, everything upstream of `gcc` has to use nix's built-in `fetchurl`, because `curl` depends on `gcc`.  Try this command on the nixpkgs source:

```
rg 'cannot use fetchpatch' nixpkgs
```

The long-term fix is #188587, but it needs nix features that are experimental (and also not very well-tested yet).
