From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: pass --with-build-sysroot=/
Date: Wed, 25 Dec 2024 21:57:39 +0000
Message-ID: <181943.c2562007946@nixpkgs.nixlore.dev>
In-Reply-To: <181943@nixpkgs.nixlore.dev>
References: <181943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181943#issuecomment-2562007946
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, `--sysroot=` handling is quite broken in `nixpkgs`. I don't think binutils-wrapper/cc-wrapper/patchelf understand any of that to work.

Also to make anything but `--sysroot=/` work under `nix` something needs to place files in that sysroot. Right now `nixpkgs` dumps everything in a top-level `/nix/store/$pkg` hierarchy. Any attempt to use `--sysroot=` outside `/` breaks most of the paths. Building the compiler with a different `--with-native-system-header-dir=` for your case might be the least painful way in the short term.

Out of curiosity: how do you populate the sysroot? Do you use symlinks to `/nix/store`? Or something more heavyweight?
