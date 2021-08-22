From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-21.05] Hardened Kernels 2021-08-18
Date: Sun, 22 Aug 2021 11:49:07 +0000
Message-ID: <135245.c903256523@nixpkgs.nixlore.dev>
In-Reply-To: <135245@nixpkgs.nixlore.dev>
References: <135245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135245#issuecomment-903256523
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4.14 won't evaluate, though that's not a regression of this PR:
```
nix-repl> (hardenedLinuxPackagesFor linux_4_14 {}).kernel 
error: The option `settings.CC_STACKPROTECTOR_REGULAR.tristate' has conflicting definition values:
- In `pkgs/os-specific/linux/kernel/common-config.nix': "y"
- In `structuredExtraConfig': "n"
```

EDIT: I'm just guessing that this is the intended way it should be called.
