From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia: driver/library version mismatch
Date: Wed, 19 Jun 2024 22:49:59 +0000
Message-ID: <138943.c2179541489@nixpkgs.nixlore.dev>
In-Reply-To: <138943@nixpkgs.nixlore.dev>
References: <138943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138943#issuecomment-2179541489
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for posterity:

I ran into this problem due to having the equivalent of this:

``` nix
environment.systemPackages = [
  pkgs.linuxPackages_latest.nvidia_x11
];
```

Removing this package made it so the correct version could be found.  In hindsight, I suppose it should be obvious this was the wrong thing to do.  I'm not sure if I'd found some advice stating I should do this, or just mistranslated something.  This was causing a host of issues for building `torch` for me that seemed very unrelated.

I was able to find this out by doing an `strace` with `nvidia-smi` and looking through the `openat` statements.  From there I identified it was pointing at an incorrect path.  From there I used `nix why depends`:

```
[logan@lithium:~]$ nix why-depends /nix/store/3qglzj7cibqafk6mg0xc0m8abls2inv5-nixos-system-lithium-24.11.20240618.ee2f568 /nix/store/5rj5jsrn0az3j8hb9d067a7p1vsvxbc4-nvidia-x11-550.90.07-6.9.5
/nix/store/3qglzj7cibqafk6mg0xc0m8abls2inv5-nixos-system-lithium-24.11.20240618.ee2f568
└───/nix/store/na8848s1accywf1qd0rqzpmdsplbs1zg-system-path
    └───/nix/store/9v4hg0p16hk1qm7yvnb8im6j0dr2jn50-nvidia-x11-550.90.07-6.9.5-bin
        └───/nix/store/5rj5jsrn0az3j8hb9d067a7p1vsvxbc4-nvidia-x11-550.90.07-6.9.5
```

This put me close enough to try removing the `pkgs.linuxPackages_latest.nvidia_x11`.

If it's helpful for reconstruction, my kernel module version is `555.52.04`.
