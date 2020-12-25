From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Fri, 25 Dec 2020 03:58:33 +0000
Message-ID: <105026.c751163086@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-751163086
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was getting this error for `mcedit` built natively on `aarch64-darwin`:

```
$ mcedit --version
Killed: 9
```

Debugging it with lldb didn't show the symptom:

```
$ lldb mcedit
(lldb) target create "mcedit"
Current executable set to 'mcedit' (arm64).
(lldb) process launch -- --version
warning: (arm64) /nix/store/w43lfkhi442vs6d9bwr3dmg28vfjc0iv-mc-4.8.25/bin/mc(0x0000000100000000) address 0x0000000100000000 maps to more than one section: mc.__TEXT and mc.__TEXT
warning: (arm64) /nix/store/w43lfkhi442vs6d9bwr3dmg28vfjc0iv-mc-4.8.25/bin/mc(0x0000000100000000) address 0x00000001000e0000 maps to more than one section: mc.__DATA and mc.__DATA
Process 19950 launched: '/Users/ivan/.nix-profile/bin/mcedit' (arm64)
warning: (arm64) /Users/ivan/.nix-profile/bin/mcedit address 0x0000000100000000 maps to more than one section: mcedit.__TEXT and mc.__TEXT
warning: (arm64) /Users/ivan/.nix-profile/bin/mcedit address 0x00000001000e0000 maps to more than one section: mcedit.__DATA and mc.__DATA
GNU Midnight Commander 4.8.25
Built with GLib 2.66.2
Built with S-Lang 2.3.2 with terminfo database
With builtin Editor
With subshell support as default
With support for background operations
With mouse support on xterm
With support for X11 events
With internationalization support
With multiple codepages support
Virtual File Systems:
 cpiofs, tarfs, sfs, extfs, ftpfs, sftpfs, fish, smbfs
Data types:
 char: 8; int: 32; long: 64; void *: 64; size_t: 64; off_t: 64;
Process 19950 exited with status = 0 (0x00000000)
```

Turns out the signature was corrupted:

```
$ codesign --verify --verbose $(which mcedit)
/Users/ivan/.nix-profile/bin/mcedit: invalid signature (code or signature have been modified)
In architecture: arm64
```

It doesn't happen with x86_64 binary that runs under rosetta, because in that case there's no signature to break:

```
$ codesign --verify --verbose /nix/store/7r77c3n2ni62wzavdwaaba8fb1l30f74-mc-4.8.25/bin/mcedit
/nix/store/7r77c3n2ni62wzavdwaaba8fb1l30f74-mc-4.8.25/bin/mcedit: code object is not signed at all
In architecture: x86_64
```

I was able to fix this by not running `postFixup`:

* https://github.com/NixOS/nixpkgs/blob/4c0f6b3c81f0233/pkgs/tools/misc/mc/default.nix#L55-L58

```
  postFixup = ''
    # remove unwanted build-dependency references
    sed -i -e "s!PKG_CONFIG_PATH=''${PKG_CONFIG_PATH}!PKG_CONFIG_PATH=$(echo "$PKG_CONFIG_PATH" | sed -e 's/./0/g')!" $out/bin/mc
  '';
```

The same can be achieved by moving this step from `postFixup` to `preFixup`, but it seems like there should be a safeguard for this error, especially since it's a non-trivial thing to debug.
