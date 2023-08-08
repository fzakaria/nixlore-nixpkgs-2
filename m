From: "ISibboI" <ISibboI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils not on scope at install-grub.pl
Date: Tue, 08 Aug 2023 13:17:17 +0000
Message-ID: <241356.c1669597718@nixpkgs.nixlore.dev>
In-Reply-To: <241356@nixpkgs.nixlore.dev>
References: <241356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241356#issuecomment-1669597718
X-GitHub-Login: ISibboI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the guidance! I have now changed line 209 in `/nix/store/ka7qp6wsjzss72x0zrswh7rp42f4rv97-nixos-install/bin/nixos-install` from
`umount -R "$mountPoint" && rmdir "$mountPoint"`
to
` umount -R "$mountPoint" && echo "now doing rmdir in nixos-install" && rmdir "$mountPoint" && echo "rmdir in nixos-install was successful"`

Now my log ends with:
```
now doing rmdir in nixos-install
/nix/var/nix/profiles/system/sw/bin/bash: line 10: rmdir: command not found
```

So clearly, the offending `rmdir` is the one in `nixos-install` at line 209.

How do I get coreutils in scope for that one?
