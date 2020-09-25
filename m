From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gstreamer 1.18.0: Build documentation?
Date: Fri, 25 Sep 2020 16:21:21 +0000
Message-ID: <98769.c699023002@nixpkgs.nixlore.dev>
In-Reply-To: <98769@nixpkgs.nixlore.dev>
References: <98769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98769#issuecomment-699023002
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's some outputs issues:

In my current pkg/gst_all_q/dirty branch, the gstreamer build fails at the end with:
```
er-1.18.0-dev
shrinking /nix/store/rgz3pgnxniq1mxc27nrhca55b805c767-gstreamer-1.18.0-dev/bin/.gst-inspect-1.0-wrapped
shrinking /nix/store/rgz3pgnxniq1mxc27nrhca55b805c767-gstreamer-1.18.0-dev/bin/.gst-launch-1.0-wrapped
shrinking /nix/store/rgz3pgnxniq1mxc27nrhca55b805c767-gstreamer-1.18.0-dev/bin/.gst-stats-1.0-wrapped
shrinking /nix/store/rgz3pgnxniq1mxc27nrhca55b805c767-gstreamer-1.18.0-dev/bin/.gst-tester-1.0-wrapped
shrinking /nix/store/rgz3pgnxniq1mxc27nrhca55b805c767-gstreamer-1.18.0-dev/bin/.gst-typefind-1.0-wrapped
gzipping man pages under /nix/store/rgz3pgnxniq1mxc27nrhca55b805c767-gstreamer-1.18.0-dev/share/man/
strip is /nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rgz3pgnxniq1mxc27nrhca55b805c767-gstreamer-1.1
8.0-dev/lib  /nix/store/rgz3pgnxniq1mxc27nrhca55b805c767-gstreamer-1.18.0-dev/bin
patching script interpreter paths in /nix/store/rgz3pgnxniq1mxc27nrhca55b805c767-gstreamer-1.18.0-dev
checking for references to /build/ in /nix/store/rgz3pgnxniq1mxc27nrhca55b805c767-gstreamer-1.18.0-dev..
.
find: '/nix/store/dgmm32a33kbkfn5ph0vhq6x3mvxrwsi2-gstreamer-1.18.0-devdoc': No such file or directory
strip is /nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/strip
builder for '/nix/store/1a6saqp68kskr6545q8iaqvgg80sjrc3-gstreamer-1.18.0.drv' failed to produce output
```
Without a `devdoc` output, the following tree is the result:
```
$ tree $(nix-build --no-out-link -A gst_all_1.gstreamer)
/nix/store/j7c92v6lz83864zxd0yizlqagr28ally-gstreamer-1.18.0
├── lib
│   ├── girepository-1.0
│   │   ├── Gst-1.0.typelib
│   │   ├── GstBase-1.0.typelib
│   │   ├── GstCheck-1.0.typelib
│   │   ├── GstController-1.0.typelib
│   │   └── GstNet-1.0.typelib
│   ├── gstreamer-1.0
│   │   ├── libgstcoreelements.so
│   │   └── libgstcoretracers.so
│   ├── libgstbase-1.0.so -> libgstbase-1.0.so.0
│   ├── libgstbase-1.0.so.0 -> libgstbase-1.0.so.0.1800.0
│   ├── libgstbase-1.0.so.0.1800.0
│   ├── libgstcheck-1.0.so -> libgstcheck-1.0.so.0
│   ├── libgstcheck-1.0.so.0 -> libgstcheck-1.0.so.0.1800.0
│   ├── libgstcheck-1.0.so.0.1800.0
│   ├── libgstcontroller-1.0.so -> libgstcontroller-1.0.so.0
│   ├── libgstcontroller-1.0.so.0 -> libgstcontroller-1.0.so.0.1800.0
│   ├── libgstcontroller-1.0.so.0.1800.0
│   ├── libgstnet-1.0.so -> libgstnet-1.0.so.0
│   ├── libgstnet-1.0.so.0 -> libgstnet-1.0.so.0.1800.0
│   ├── libgstnet-1.0.so.0.1800.0
│   ├── libgstreamer-1.0.so -> libgstreamer-1.0.so.0
│   ├── libgstreamer-1.0.so.0 -> libgstreamer-1.0.so.0.1800.0
│   └── libgstreamer-1.0.so.0.1800.0
├── libexec
│   └── gstreamer-1.0
│       ├── gst-completion-helper
│       ├── gst-hotdoc-plugins-scanner
│       ├── gst-plugin-scanner
│       ├── gst-plugins-doc-cache-generator
│       └── gst-ptp-helper
└── share
    ├── gdb
    │   └── auto-load
    │       └── nix
    │           └── store
    │               └── j7c92v6lz83864zxd0yizlqagr28ally-gstreamer-1.18.0
    │                   └── lib
    │                       └── libgstreamer-1.0.so.0.1800.0-gdb.py
    ├── gstreamer-1.0
    │   └── gdb
    │       ├── glib_gobject_helper.py
    │       └── gst_gdb.py
    └── locale
        ├── af
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── ast
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── az
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── be
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── bg
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── ca
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── cs
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── da
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── de
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── el
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── en_GB
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── eo
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── es
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── eu
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── fi
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── fr
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── fur
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── gl
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── hr
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── hu
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── id
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── it
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── ja
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── lt
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── nb
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── nl
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── pl
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── pt_BR
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── ro
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── ru
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── rw
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── sk
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── sl
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── sq
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── sr
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── sv
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── tr
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── uk
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── vi
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        ├── zh_CN
        │   └── LC_MESSAGES
        │       └── gstreamer-1.0.mo
        └── zh_TW
            └── LC_MESSAGES
                └── gstreamer-1.0.mo

97 directories, 71 files
```
