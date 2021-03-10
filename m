From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issue with maturinBuildHook during cross-compilation
Date: Wed, 10 Mar 2021 15:55:23 +0000
Message-ID: <115601.c795645304@nixpkgs.nixlore.dev>
In-Reply-To: <115601@nixpkgs.nixlore.dev>
References: <115601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115601#issuecomment-795645304
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (a) Fix this in nixpkgs by passing `--interpreter $(which python)` (or its moral equivalent)?

We should definitely do this. IMO being specific better than trying to detect all different Python version.

> (c) File a bug report with the rust standard library?

We should definitely do this, but I am not sure yet whether this is a bug in the Rust standard library or in qemu system emulation. The Rust example is a bit more complex than the C example, because Rust's `Command` sets up a pipe for the parent and child process, `fork`s, attempts to `execvp` in the child and communicates `execvp` failure through the pipe. It relies on a lot of specific POSIX behavior, such as `O_CLOEXEC` on the pipe and that writes to the pipe are atomic for small buffer sizes.

I am not very familiar with the specifics of qemu user emulation, but as far as I remember it translates system calls done in the emulated platform to native system calls. I guess it could also be possible that some syscall semantics are violated and that this is thus a Rust problem.
