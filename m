From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] box86: init at 0.2.6
Date: Tue, 07 Jun 2022 13:30:51 +0000
Message-ID: <174113.c1148679893@nixpkgs.nixlore.dev>
In-Reply-To: <174113@nixpkgs.nixlore.dev>
References: <174113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174113#issuecomment-1148679893
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hello` doesn't work 🤔
```bash
$ /nix/store/nd9cygzqn4vr5jr2sznajz698i5r13mi-box86-0.2.6/bin/box86 $(nix-build '<nixpkgs>' -A pkgs.hello --system i686-linux --no-out-link)/bin/hello
Box86 with Dynarec v0.2.6 nogit built on Jan  1 1980 00:00:00
$ /nix/store/nd9cygzqn4vr5jr2sznajz698i5r13mi-box86-0.2.6/bin/box86 $(nix-build '<nixpkgs>' -A pkgs.coreutils --system i686-linux --no-out-link)/bin/uptime
Box86 with Dynarec v0.2.6 nogit built on Jan  1 1980 00:00:00
Error: PltResolver: Symbol __prctl_time64(ver 2: __prctl_time64@GLIBC_2.34) not found, cannot apply R_386_JMP_SLOT 0x821ea50 (0x804d036) in /nix/store/436zxq4ics2mmxfh4iswj2lf6bpjabxr-coreutils-9.0/bin/uptime
$ /nix/store/nd9cygzqn4vr5jr2sznajz698i5r13mi-box86-0.2.6/bin/box86 $(nix-build '<nixpkgs>' -A pkgs.coreutils --system i686-linux --no-out-link)/bin/who
Box86 with Dynarec v0.2.6 nogit built on Jan  1 1980 00:00:00
Error: PltResolver: Symbol __prctl_time64(ver 2: __prctl_time64@GLIBC_2.34) not found, cannot apply R_386_JMP_SLOT 0x821ea50 (0x804d036) in /nix/store/436zxq4ics2mmxfh4iswj2lf6bpjabxr-coreutils-9.0/bin/who
$ /nix/store/nd9cygzqn4vr5jr2sznajz698i5r13mi-box86-0.2.6/bin/box86 $(nix-build '<nixpkgs>' -A pkgs.coreutils --system i686-linux --no-out-link)/bin/mktemp
Box86 with Dynarec v0.2.6 nogit built on Jan  1 1980 00:00:00
Error: PltResolver: Symbol __prctl_time64(ver 2: __prctl_time64@GLIBC_2.34) not found, cannot apply R_386_JMP_SLOT 0x821ea50 (0x804d036) in /nix/store/436zxq4ics2mmxfh4iswj2lf6bpjabxr-coreutils-9.0/bin/mktemp
$ /nix/store/nd9cygzqn4vr5jr2sznajz698i5r13mi-box86-0.2.6/bin/box86 $(nix-build '<nixpkgs>' -A pkgs.coreutils --system i686-linux --no-out-link)/bin/uname -a
Box86 with Dynarec v0.2.6 nogit built on Jan  1 1980 00:00:00
Error: PltResolver: Symbol __prctl_time64(ver 2: __prctl_time64@GLIBC_2.34) not found, cannot apply R_386_JMP_SLOT 0x821ea50 (0x804d036) in /nix/store/436zxq4ics2mmxfh4iswj2lf6bpjabxr-coreutils-9.0/bin/uname
$ /nix/store/nd9cygzqn4vr5jr2sznajz698i5r13mi-box86-0.2.6/bin/box86 $(nix-build '<nixpkgs>' -A pkgs.coreutils --system i686-linux --no-out-link)/bin/whoami
Box86 with Dynarec v0.2.6 nogit built on Jan  1 1980 00:00:00
Error: PltResolver: Symbol __prctl_time64(ver 2: __prctl_time64@GLIBC_2.34) not found, cannot apply R_386_JMP_SLOT 0x821ea50 (0x804d036) in /nix/store/436zxq4ics2mmxfh4iswj2lf6bpjabxr-coreutils-9.0/bin/whoami
```
