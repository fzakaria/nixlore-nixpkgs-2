From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add musl patches
Date: Sun, 17 Oct 2021 13:15:59 +0000
Message-ID: <141980.c945120582@nixpkgs.nixlore.dev>
In-Reply-To: <141980@nixpkgs.nixlore.dev>
References: <141980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141980#issuecomment-945120582
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It'll be especially helpful for users relying on static binaries with systemd/udev dependencies.

This currently only fixes `pkgsMusl.systemdMinimal`. `pkgsStatic.systemdMinimal` will need some additional work because of how we patch `dlopen`s.

> Is Yocto the right upstream to use for these? I thought it was OpenEmbedded

Good point, even though I have worked with yocto/OE stuff for quite some time, the distinction is not completely clear to me. I will check which is the initial source and update this accordingly.

> What's musl.diff? Why are the changes in there not taken care of by the OpenEmbedded/Yocto musl patchset?

These changes were made by me because I could not find anything for the compiler warnings/errors in OE or other distros.

One of the changes might not be handled by OE because it only fixes a warning and maybe OE ignores compiler warnings?
They also build with different features enabled, even though I tried to get the build flags for musl to match the OE config.
