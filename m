From: "sporksmith" <sporksmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building rust lib with wasm-pack is not reproducible
Date: Sun, 27 Nov 2022 05:14:07 +0000
Message-ID: <112535.c1328173640@nixpkgs.nixlore.dev>
In-Reply-To: <112535@nixpkgs.nixlore.dev>
References: <112535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112535#issuecomment-1328173640
X-GitHub-Login: sporksmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Came here to report basically the same issue.

Using strace I was able to figure out that while the rustup package installs a rustc in the nix store, that's just a wrapper that invokes a rustc outside the store - in my case inside ~/.rustup. That toolchain is patched to link against nix libraries, but since it is not itself versioned in the nix store, they're not necessarily the right versions. In my case the version in ~/.rustup was hard-linked against glibc 2.33, which was causing problems from a nix shell that was using glibc 2.35.

I was able to work around the issue by setting the `RUSTUP_HOME` directory to a directory inside my project (i.e. next to my `shell.nix`), so that it wouldn't interfere or be interfered with by toolchains on the system or other projects. It's not a great workaround, though.
