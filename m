From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc_multi: fix invalid 32bit glibc when cross compiling
Date: Sun, 12 Mar 2023 17:08:39 +0000
Message-ID: <220192.c1465250084@nixpkgs.nixlore.dev>
In-Reply-To: <220192@nixpkgs.nixlore.dev>
References: <220192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220192#issuecomment-1465250084
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that does not look correct. If I build the normal glibc_multi then I'm mixing a build glibc32 with a host glibc64.

Doesn't but it is all right. That is because `pkgsi686Linux` is not cross set but native one. That means that `buildPackages` is set itself. The proof from `nix repl`:

```
nix-repl> :lf nixpkgs
Added 15 variables.

nix-repl> legacyPackages.x86_64-linux.pkgsi686Linux.buildPackages.buildPlatform.system
"i686-linux"

nix-repl> legacyPackages.x86_64-linux.pkgsi686Linux.buildPackages.hostPlatform.system
"i686-linux"

nix-repl> legacyPackages.x86_64-linux.pkgsi686Linux.buildPackages.targetPlatform.system
"i686-linux"
```

Edit: I think that this is especially counter-intuitive but it is the current state. Another counter-intuitive thing I described here https://github.com/NixOS/nixpkgs/issues/212494#issuecomment-1404833636. This only tries to fix stuff in the state they are.
