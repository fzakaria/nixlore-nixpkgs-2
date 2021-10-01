From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Fix installed version regexp
Date: Fri, 01 Oct 2021 00:00:05 +0000
Message-ID: <140046.c931787549@nixpkgs.nixlore.dev>
In-Reply-To: <140046@nixpkgs.nixlore.dev>
References: <140046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140046#issuecomment-931787549
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to add a bit of context here since I originally wrote this code:  I did incorrectly assume the version string would always just be a series of digits, however, if it was originally installed by NixOS then it would be.  From a closer look at the code (`boot/efi/boot.c` line 28), we see that it is set to whatever `GIT_VERSION` is set to:
```c
static const char _used_ _section_(".sdmagic") magic[] = "#### LoaderInfo: systemd-boot " GIT_VERSION " ####";
```

`GIT_VERSION` is set via `src/version/version.h.in` from `@VCS_TAG@`, which can be set via meson using `-Dversion-tag`.  (This is how arch sets their custom version tag).

Another thing is that `bootctl update` itself will only update the boot loader if it detects that its version is newer than the one present.  (see `src/boot/bootctl.c`, and track how `verb_install` will indirectly call  `copy_file_with_version_check`, which calls down to `compare_version`. Earlier this year it looks like they replaced the simple version comparator with a more complicated one (`strversmp_improved`).

Since `bootctl update` will already do the version comparison for us, and duplicating that functionality in our code would be error prone, perhaps we can just always run `bootctl update`?  I don't recall my original reasoning for duplicating the version comparison in `systemd-boot-builder.py`, but if it's not needed then we should try to get rid of it.
