From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: split debuginfod into its own output
Date: Sun, 11 Jun 2023 00:25:48 +0000
Message-ID: <235618.c1585872346@nixpkgs.nixlore.dev>
In-Reply-To: <235618@nixpkgs.nixlore.dev>
References: <235618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235618#issuecomment-1585872346
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says d7ccc25142f62b4c25a75ae016a1ff552cc446d4 `elfutils: split debuginfod into its own output` broke aat least `gdb` and `linuxPackages_latest.systemtap` in `staging`.
```
checking for libdebuginfod >= 0.179... no
configure: error: "--with-debuginfod was given, but libdebuginfod is missing or unusable
."
make[1]: *** [Makefile:11481: configure-gdb] Error 1
```
```
error: builder for '/nix/store/fmbv5f1z1zw051kra0p318wchldh5gwa-systemtap-4.8.drv' failed with exit code 2;
       last 10 log lines:
       > util.cxx:51:10: fatal error: elfutils/debuginfod.h: No such file or directory
       >    51 | #include <elfutils/debuginfod.h>
       >       |          ^~~~~~~~~~~~~~~~~~~~~~~
       > compilation terminated.
```
Is there practical difference in closure size? `systemd` is not an optional dependency on `NixOS`. And `elfutils` is an development-style dependency. It sounds reasonable to have a bit closure around it.
