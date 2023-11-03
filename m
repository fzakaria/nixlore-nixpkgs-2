From: "ardishko" <ardishko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: gamescope fails to launch when used from within steam
Date: Fri, 03 Nov 2023 15:51:34 +0000
Message-ID: <214275.c1792689425@nixpkgs.nixlore.dev>
In-Reply-To: <214275@nixpkgs.nixlore.dev>
References: <214275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214275#issuecomment-1792689425
X-GitHub-Login: ardishko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I just wanted to real quickly add some context with my knowledge of how Steam works. 

this part is not the issue and is an ""issue"" about the steam overlay, it happens because there is both a 32 bit and 64 bit version of the overlay both of which are loaded when you launch a 32bit or 64bit game, so this is not related. It happens every time you launch a game on any distro without fail since a game cannot both be 32 and 64 bit.
`
ERROR: ld.so: object '/home/me/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.`

Everything else in this log seems normal, outside of this part:

`Xwayland: symbol lookup error: /nix/store/lkbxlllgchqavfl6ldz60vx0p7gkzc08-libkrb5-1.20.1/lib/libcom_err.so.3: undefined symbol: k5_os_mutex_destroy, version krb5support_0_MIT` which could point to a missing library. the mentioned "`libcom_err.so`" might be what we need to look at here.

Also, thank you so much to  @GrabbenD for posting the workaround too, I was getting a headache dealing with this.
