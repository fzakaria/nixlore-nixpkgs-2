From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Getting segmentation fault on running lxappearance
Date: Thu, 18 May 2023 10:35:44 +0000
Message-ID: <163760.c1552861759@nixpkgs.nixlore.dev>
In-Reply-To: <163760@nixpkgs.nixlore.dev>
References: <163760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163760#issuecomment-1552861759
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since that's closed, this is probably a separate issue

i'm getting segfault without the glibc line (on sway)

(built with `dontStrip = true;` on lxappearance and libX11)
```
> result/bin/lxappearance
[1]    3971364 segmentation fault (core dumped)  result/bin/lxappearance
```
```
(gdb) bt full
#0  0x0000000000e9e660 in ?? ()
No symbol table info available.
#1  0x00007fd592cf092d in XInternAtom (dpy=0xeb3590, name=name@entry=0x40a389 "_LXSESSION", onlyIfExists=onlyIfExists@entry=1) at IntAtom.c:175
        atom = <optimized out>
        sig = 140555279423217
        idx = -825010704
        n = 32766
        rep = {type = 192 '\300', pad1 = 106 'j', sequenceNumber = 37578, length = 32725, atom = 15405728, pad2 = 0, pad3 = 1, pad4 = 0, pad5 = 0, pad6 = 0}
#2  0x0000000000405cee in check_lxsession () at lxappearance.c:89
No locals.
#3  main (argc=<optimized out>, argv=<optimized out>) at lxappearance.c:643
        err = 0x0
        b = <optimized out>
(gdb)
```
i tried to build from the 5 year newer source from github, but couldn't get the build working

is there another GUI app that works on sway i can use to select a cursor theme?
