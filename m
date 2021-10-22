From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Processes started by cross emulator can't exec other binaries (?)
Date: Fri, 22 Oct 2021 19:30:57 +0000
Message-ID: <119885.c949908670@nixpkgs.nixlore.dev>
In-Reply-To: <119885@nixpkgs.nixlore.dev>
References: <119885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119885#issuecomment-949908670
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically the execve call goes straight to the kernel, which doesn't know it's supposed to be emulating.

Unfortunately there is no upstream support for this, but there are downstream patches which fix this:
https://github.com/pld-linux/qemu/blob/9793852df1b6132791fd7995b4eedd04d6c7948e/qemu-user-execve.patch
