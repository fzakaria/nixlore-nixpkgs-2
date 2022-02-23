From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Riscv gcc refuses to evaluate for riscv64-embedded
Date: Wed, 23 Feb 2022 03:21:06 +0000
Message-ID: <120240.c1048415565@nixpkgs.nixlore.dev>
In-Reply-To: <120240@nixpkgs.nixlore.dev>
References: <120240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120240#issuecomment-1048415565
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to still be an issue: https://hydra.nixos.org/job/nixpkgs/binutils-2.36/spike.x86_64-linux#tabs-status

configure is able to pick up on the fact that `getprogname` is unsupported, but somehow this is not reflected at compile time when using gnulib. An easy, if unsatisfying, workaround is:
```
spike.overrideAttrs (oldAttrs: rec {                                                            
        doInstallCheck = false;                                                                                        
        installCheckPhase = "";                                                                        
})
```
This will remove the dependency on the offending `hello` package but doesn't bring us closer to root-causing the issue.
