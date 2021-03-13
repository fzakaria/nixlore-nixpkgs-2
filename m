From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: 2.0.4 -> 2.0.6-rc1
Date: Sat, 13 Mar 2021 23:07:59 +0000
Message-ID: <115310.c798799630@nixpkgs.nixlore.dev>
In-Reply-To: <115310@nixpkgs.nixlore.dev>
References: <115310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115310#issuecomment-798799630
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Another Review per https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on *x86-64*
- [x] executables tested on *x86-64*
- [ ] all depending packages build

More:

- [x] booted *x86-64 gpt/bios* system
- [x] booted *x86-64 gpt/efi* system
- [x] checked package license: still *GPL3+* according to source repo

##### Comments

* Tested after cherry-picking the pull requests's only commit 55eb638d8922f723788cd019345caeaa6dc69ec7 on top of current nixos-unstable, that is 916ee862e87ac5ee2439f2fb7856386b4dc906ae.
* Tested with same configuration.nix as in my previous review comment.
* I'm seeing the same error messages as reported in my previous review comment (with different package hashes, naturally).  Both systems (this time gpt/bios instead of mbr/bios) boot fine.
* I'm *not* seeing the "Internal error: Unreleased memory pool(s) found." error messages reported by @mweinelt.
* git-bisect in grub's repository showed me this commit causing the error message about the missing `locale` directory:

  https://git.savannah.gnu.org/cgit/grub.git/commit/?id=8451454889f3b46312cc16eb07970d6c20da0812

  However, the commit message point to this commit as the root cause:

  https://git.savannah.gnu.org/cgit/grub.git/commit/?id=3d8439da8c9a4acf9bc1c41b364ec6e1680ef052

  I successfully tested adding `--disable-nls` to the `configureFlags` in the build recipe: The error message no longer appears on x86-64/linux and grub still boots gpt/efi, gpt/bios and mbr/bios systems.

  I don't know if this breaks nls-support on other plattforms.  Also, it might be better to actually enable nls support, possibly by adding a necessary library to grub's dependencies.  I followed some traces in the source code up to a configure flag `--localedir` that might control the location of that "missing" directory, but I couldn't figure out how that flag would help anything.
