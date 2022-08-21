From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd breaks post-boot network because of loading driver without firmware
Date: Sun, 21 Aug 2022 23:39:46 +0000
Message-ID: <186963.c1221645123@nixpkgs.nixlore.dev>
In-Reply-To: <186963@nixpkgs.nixlore.dev>
References: <186963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186963#issuecomment-1221645123
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I *think* the reason this works without systemd stage 1 is because that `local-cmds` script is run when the stage 2 root is actually mounted at `/`; wheres in `initrd-nixos-activation.service`, it's mounted at `/sysroot` and the script is just run in a `chroot`. So when the script does `modprobe brcmfmac`, the userspace `modprobe` tool does search the `chroot` root for the kernel module and finds it, but then the kernel searches the *actual root* (the stage 1 root) for firmware and *doesn't* find it.

That's also my analysis from 8 comments above 😉

> 
> So there's a number of ways this could be fixed. For instance, we could bind mount `/sysroot/nix/store` over `/nix/store` in stage 1 (though we would *probably* have to unmount it in `initrd-switch-root.service`'s `ExecStartPre` or something). Or we could copy firmware from stage 2 into stage 1. Or we could move firmware into `/run` so that it's there in both the chroot and the stage 1 root (I actually like this option the best for mostly unrelated reasons. I have... *plans* that involve firmware being somewhat mutated during boot)

As i said i few comments above, i tried the bind mounting of `/nix` over `/sysroot/nix` and, indeed, it fixed the issue 🙂

So yes, if you consider that we can't really forbid modules from being loaded from activation, then yes i also think the bind mounting is the best solution. In `/run` is quite elegant!
