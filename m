From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Question] enable additional/optional udisks modules
Date: Sat, 06 Aug 2022 14:51:41 +0000
Message-ID: <185414.c1207228146@nixpkgs.nixlore.dev>
In-Reply-To: <185414@nixpkgs.nixlore.dev>
References: <185414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185414#issuecomment-1207228146
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We try to use the default upstream configuration since that is usually the most tested one.

The reason for certain feature being disabled upstream vary:

- It can be experimental or cause instability – we do not want to enable those.
- It can just require less common dependencies and upstream disabled it to avoid bothering people who do not have those dependencies available – we usually want to enable such features, unless the dependency bloats the closure too much.
- …

Try checking the repo for any documentation describing the status of the features, look if other distros enable them (and check their commit histories and changelogs for details), or ask upstream for explanation.

-----

Current configure report:


```
               udisks 2.9.4
             ================

        prefix:                     /nix/store/61bbmj2n9rrz7pj49q1r8zh3hmyv0kdb-udisks-2.9.4
        libdir:                     /nix/store/61bbmj2n9rrz7pj49q1r8zh3hmyv0kdb-udisks-2.9.4/lib
        libexecdir:                 /nix/store/61bbmj2n9rrz7pj49q1r8zh3hmyv0kdb-udisks-2.9.4/libexec
        bindir:                     /nix/store/61bbmj2n9rrz7pj49q1r8zh3hmyv0kdb-udisks-2.9.4/bin
        sbindir:                    /nix/store/61bbmj2n9rrz7pj49q1r8zh3hmyv0kdb-udisks-2.9.4/sbin
        datadir:                    ${datarootdir}
        sysconfdir:                 /etc
        localstatedir:              /var
        docdir:                     /nix/store/61bbmj2n9rrz7pj49q1r8zh3hmyv0kdb-udisks-2.9.4/share/doc/udisks
        introspection:              yes

        udevdir:                    $(out)/lib/udev
        systemdsystemunitdir:       $(out)/etc/systemd/system
        tmpfilesdir:                
        using libsystemd-login:     yes
        using libelogind:           no
        use /media for mounting:    no
        acl support:                yes
        using libmount/utab:        yes

        compiler:                   gcc
        cflags:                      -Wall -W -Wextra -Wcast-align -Wdeclaration-after-statement -Wendif-labels -Werror=format-security -Werror=implicit-function-declaration -Werror=overflow -Wformat-nonliteral -Wformat=2 -Wimplicit -Winit-self -Wmissing-declarations -Wmissing-format-attribute -Wmissing-include-dirs -Wmissing-noreturn -Wmissing-prototypes -Wnested-externs -Wno-inline -Wno-long-long -Wno-missing-field-initializers -Wno-overlength-strings -Wno-switch-enum -Wno-unused-parameter -Wno-unused-result -Wold-style-definition -Wpacked -Wpointer-arith -Wshadow -Wsign-compare -Wstrict-aliasing=2 -Wstrict-prototypes -Wundef -Wuninitialized -Wvla -Wwrite-strings -fdata-sections -fdiagnostics-show-option -ffast-math -ffunction-sections -fno-common -fno-strict-aliasing -D_LARGEFILE64_SOURCE -D_FILE_OFFSET_BITS=64
        cppflags:                   

        Maintainer mode:            no
        Building api docs:          yes
        Building man pages:         yes

        Enable daemon:              yes
        Enable modules:             no

        BTRFS module:               no
        iSCSI module:               no
        LVM2  module:               no
        LVMCache:                   no
        Zram module:                no
        LibStorageMgmt module:      no
        Bcache module:              no
        VDO module (deprecated):    no
```
