From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Tue, 20 Oct 2020 19:17:21 +0000
Message-ID: <100655.c713082519@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-713082519
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, and thanks for the help !

> @nyanloutre, to clarify, if you apply these two workarounds (both of which are entirely unsupported and are done at your own risk, but they provide useful information):
> 
>     * generate `/etc/ld.so.cache`
> 
>     * hack the `_start-container-in-background` script to add `--filesystem=/nix` next to the other `--filesystem` options
> 
> 
> is that sufficient to make Proton 5.13 work? (I suspect the answer is no, but I hope I'm wrong.)

It still doesn't launch any games, I have this error:
```
ERROR: ld.so: object '/home/paul/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
/mnt/hdd/Steam/steamapps/common/SteamLinuxRuntime_soldier/pressure-vessel/bin/pressure-vessel-adverb: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
ERROR: ld.so: object '/home/paul/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
/mnt/hdd/Steam/steamapps/common/SteamLinuxRuntime_soldier/pressure-vessel/bin/pressure-vessel-adverb: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
```
> 
> I'm not familiar with NixOS, except knowing that it's non-FHS. What's in `/nix`? Does it contain executables, libraries and static data belonging to OS-level packages, like `/usr` on a FHS system? Or does it contain system-specific variable data, like `/etc`, `/var` and `/run` on a FHS system? Or does it contain user data, like `/home` and `/srv` on a FHS system? Or some mixture of those?

In Nixos every binary and libs are located in /nix, everything else is only simlinks.
To make Steam work, NixOS is using bwrap to give it an FHS environment. Unfortunatly it's not enough to make the steam runtime work.

> If there are symbolic links into `/nix` from locations like `/usr` and `/lib`, are they absolute (`/lib/foo -> /nix/path/to/foo`), or relative (`/lib/foo -> ../nix/path/to/foo`), or a mixture? (This affects where we have to put it in the container to make it work: `/nix`, or `/run/host/nix`, or both.)

The links are always absolute and point to /nix/store/xxxxxxxxxxx-libfoo/...

> Where does a NixOS system normally keep its `ld.so` cache, and where will NixOS' glibc look for it?

NixOS doesn't have an ld.so cache, but it may be possible to generate it in the wrapper script that already launch steam in a bwrap.
