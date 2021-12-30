From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libredirect fails to build on aarch64-darwin
Date: Thu, 30 Dec 2021 18:56:46 +0000
Message-ID: <152667.c1003146303@nixpkgs.nixlore.dev>
In-Reply-To: <152667@nixpkgs.nixlore.dev>
References: <152667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152667#issuecomment-1003146303
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One data point I have for you - on linux at least, when using `LD_PRELOAD` with qemu-emulated binaries it causes weirdness because the `LD_PRELOAD` gets applied to the linking/execution of **qemu**. So the linker finds itself asked to preload an aarch64 binary to an x86 program (assuming this is an x86 machine). Normally that just prints an error message, skips the lib and continues, at which point qemu tends to pick up the `LD_PRELOAD` and do it itself. But for all I know on macos it's a hard failure - I'm not tremendously familiar with binary emulation on macos nix.

On linux, the most trouble it causes is if something is reading the output of the program and it chokes on the unexpected warning/error, and I'm eyeing up the patch @ https://sourceware.org/bugzilla/show_bug.cgi?id=20172 to possibly work around that.
