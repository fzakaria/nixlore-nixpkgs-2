From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koreader: init at 2022.05.1 (built from source)
Date: Sun, 26 Jun 2022 22:27:20 +0000
Message-ID: <178557.c1166663694@nixpkgs.nixlore.dev>
In-Reply-To: <178557@nixpkgs.nixlore.dev>
References: <178557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178557#issuecomment-1166663694
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The main reason we "vendor" e.g. zstd is because the primary target is embedded systems.

This is stretching the word "embedded"... these aren't microcontrollers running an RTOS.  All the popular ebook devices (Kindles and Kobos) are full-fledged `arm-linux-gnueabi` machines -- Linux, glibc, and all.  Kindles even have their own `glib.so`, and koreader uses it.  AFAICT "kindle build" of koreader just sets `CC=arm-linux-gnueabi-${CC}` and decides which touchscreen+eink driver gets built.

> It should be perfectly fine to use ...

Thanks for clarifying.  Does this statement apply to ereader builds as well?  Because those are the ones that really matter.  Being able to `nix build pkgsCross.arm32-linux.koreader.kindle` and `rsync` it to my device is a goal.

Also, curious, what is different about MuPDF?  Koreader seems to backport a huge amount of material to mupdf-1.13.0; did something awful happen in the following release?

> But yes, if you run the tests you should get a reasonably decent indication.

It is not clear that getting the tests to run inside the nix sandbox is feasible.

They expect network access, only partly in order to download more lua packages that aren't used during the build.  It's extremely tedious to work on them inside the sandbox because the tests run after the entire build has finished, and the build takes a long time, and AFAICT nix doesn't have good support for restarting partially-completed sandboxed builds.  Modularizing the build into separate derivations would need to come first.
 
> some kind of `MINIMAL_DESKTOP` variable to say that we're in some kind of Debubuntu/NixOS environment

This is slightly funny since I don't run NixOS and am frequently told that my workstation isn't a "desktop" because it omits certain software ;)  But I guess all terminology is loaded in some way.
