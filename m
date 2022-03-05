From: "BBBSnowball" <BBBSnowball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bison: Test failures while building with qemu-binfmt (e.g. armv7l-linux)
Date: Sat, 05 Mar 2022 18:19:13 +0000
Message-ID: <154308.c1059809653@nixpkgs.nixlore.dev>
In-Reply-To: <154308@nixpkgs.nixlore.dev>
References: <154308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154308#issuecomment-1059809653
X-GitHub-Login: BBBSnowball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is the relevant config for Arch: https://aur.archlinux.org/cgit/aur.git/tree/qemu-static.conf?h=binfmt-qemu-static

It passes flags C and F but not P. P would be for "preserve program name", which is the relevant part. Unfortunately, it will *not* work to just pass that flag because the interpreter program has to be adjusted (i.e. you have to write a script that accepts the additional argument and passes things on to qemu in the right way). You can check in `/proc/sys/fs/binfmt_misc` which flags are actually set.

Maybe you should go the easy route: Verify that the program name is the only thing that is amiss for the tests and then build without the tests.
