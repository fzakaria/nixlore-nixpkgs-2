From: "poliorcetics" <poliorcetics@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils not on scope at install-grub.pl
Date: Thu, 31 Oct 2024 13:43:38 +0000
Message-ID: <241356.c2449877153@nixpkgs.nixlore.dev>
In-Reply-To: <241356@nixpkgs.nixlore.dev>
References: <241356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241356#issuecomment-2449877153
X-GitHub-Login: poliorcetics
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same issue with `mount` and not `rmdir`: there was previously an issue for it there: https://github.com/NixOS/nixpkgs/issues/220211, and it seems I am encountering it again

I tried writing a patch for it (adding an `echo "POLIORCETICS: going to call 'mount'` inside the call to `nixos-enter`)
```nix
    overlays = [
      (final: super: {
        nixos-install-tools = super.nixos-install-tools.overrideAttrs (prev: {
          patches = (prev.patches or [ ]) ++ [ ./nixos-install.patch ];
        });
      })
    ];
```

but that didn't pick up the patch

The error I'm getting looks like this:
```installing the boot loader...
setting up /etc...
/nix/var/nix/profiles/system/sw/bin/bash: line 7: mount: command not found
/nix/var/nix/profiles/system/sw/bin/bash: line 8: mount: command not found```
