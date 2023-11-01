From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix multiple issues with lldb 15-17
Date: Wed, 01 Nov 2023 20:18:41 +0000
Message-ID: <252015.c1789616557@nixpkgs.nixlore.dev>
In-Reply-To: <252015@nixpkgs.nixlore.dev>
References: <252015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252015#issuecomment-1789616557
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems the paths keep being wrong, not only are the symlinks pointing to nowhere, but I think also that lldb is looking in the wrong place on osx under nix

_lldb.cpython-311-darwin.so -> ../../../liblldb.dylib

is always incorrect for me, no matter how I try relinking this or copying, the multiple outputs may be throwing me off

I have been able to get this fixed

lldb-argdumper -> ../../../../../../../tmp/nix-build-lldb-14.0.6.drv-0/lldb-src-14.0.6/lldb/build/bin/lldb-argdumper

but it doesn't seem to fix the underlying issue, I'm a bit stuck and I hope someone else takes a look at this.

https://github.com/llvm/llvm-project/blob/6266b964202336a02f40007928719e060bc81694/lldb/source/Host/common/HostInfoBase.cpp#L248

I feel it's giving us a clue that it should be finding this under Framework.LLDB but I haven't seen any framework outputs when I build lldb on darwin+nix. Maybe a patch will fix it for darwin users. I'm not sure if there's a better solution or it's already being worked on elsewhere.
