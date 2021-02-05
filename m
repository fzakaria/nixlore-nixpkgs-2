From: "lechner" <lechner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 4.5.0 -> 4.6.0
Date: Fri, 05 Feb 2021 11:30:58 +0000
Message-ID: <111687.c773977332@nixpkgs.nixlore.dev>
In-Reply-To: <111687@nixpkgs.nixlore.dev>
References: <111687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111687#issuecomment-773977332
X-GitHub-Login: lechner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the guilty commit causing the dependency cycle appears to be here:

Thank you for finding that! Now I can write a patch to restore the reproducible build in time for Debian's upcoming release!

> On the `--enable-distro` option, I suggest sticking to `--enable-all` for nixpkgs

Please do. I will be back to standardize the exposed ABI across distributions. My attempt was premature. Sorry about the extra work.

> the main reason for not installing options.h in the distro build, as per the source comment in `include.am`) is not an issue for nixpkgs

I think the `Multi-Arch` issue is moot with the modern file system hierarchy. I will probably ask upstream to change it to make packaging easier everywhere.

Thank you @mcmtroffaes for working on this so promptly! Please feel free to write with any questions when backporting to your `stable` release—even by [email](mailto:lechner@debian.org) if needed, although the Github notifications seem to work fine.
