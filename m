From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_{15,16,17}.lldb: broken, "ModuleNotFoundError: No module named 'lldb'"
Date: Thu, 31 Mar 2022 18:24:16 +0000
Message-ID: <166604.c1084953473@nixpkgs.nixlore.dev>
In-Reply-To: <166604@nixpkgs.nixlore.dev>
References: <166604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166604#issuecomment-1084953473
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, seems the packaging of the python bits is broken.

We expect python bits to all be in the "lib" output.  We [wrap lldb to find its python bits in `.lib`](https://github.com/NixOS/nixpkgs/blob/366a59cdc312601b1d711a066e858bbf49bb9885/pkgs/development/compilers/llvm/14/lldb/default.nix#L100) and even [check for presence of some python files in that output during installCheckPhase](https://github.com/NixOS/nixpkgs/blob/366a59cdc312601b1d711a066e858bbf49bb9885/pkgs/development/compilers/llvm/14/lldb/default.nix#L94).

However, all the python bits end up in the primary output, which is probably why this is broken.  Hmm.

EDIT: okay, the installCheckPhase isn't running, since checks aren't enabled by default (:disappointed:), but we can set `doInstallCheck = true`.  I'll make a pass for this in a bit...

So main thing is just convincing LLDB to install its python bits where we expect them (or move them, etc.).
