From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: missing libc in RPATH breaks executables in initramfs
Date: Wed, 18 Aug 2021 22:29:28 +0000
Message-ID: <132212.c901471149@nixpkgs.nixlore.dev>
In-Reply-To: <132212@nixpkgs.nixlore.dev>
References: <132212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132212#issuecomment-901471149
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QEMU has `autoPatchelfHook` applied, which reconstructs the runpath by first deleting it and then readding directories for all libraries ldd is not able to find. ldd however always finds glibc libraries because it implicitly supplies them from the library directory of the glibc is comes from. This means that glibc libraries are not included in the newly constructed runpath.
This is not a problem in normal use because ldd's behavior is taken from the dynamic linker, which also supplies libraries from glibc's library directory. But the initramfs-constructing script does not look for these libraries in that spot, so it cannot copy them.
There are two possible solutions to the problem: change `autoPatchelfHook` to include the glibc library directory in the runpath, or have the script constructing the initramfs look for libraries in the glibc library directory.
I'm not sure what the right thing to do is here, maybe @aszlig or @DavHau as main editors of the hook can enlighten whether it should be changed to include the glibc library directory in the executables' runpath, as those that have not been subjected to it do?
