From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] briar-desktop: init at 0.2.1-beta
Date: Sun, 10 Dec 2023 11:05:26 +0000
Message-ID: <157291.c1848931872@nixpkgs.nixlore.dev>
In-Reply-To: <157291@nixpkgs.nixlore.dev>
References: <157291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157291#issuecomment-1848931872
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sebkur

> Could you maybe explain or point me to a resource explaining why we cannot run our own tor binary on NixOS? Thanks!

1. NixOS isn't FHS-compliant. It doesn't have `/usr/lib`, or `/lib`. This means any binaries compiled for traditional Linux distros won't work out of the box - they have to either be patched, or run in a sandbox (usually using `steam-run` or `appimage-run`).
2. Any self-respecting Linux distro maintainer will try to remove vendored deps *as much as it is feasible*, because vendoring introduces duplication of storage space, duplication of efforts (if version X of library Y is broken/requires a workaround or a security fix, you now have to fix not only the package Y, but also all packages that vendor it). In fact, excessive vendoring is grounds for not packaging something at all (for example, I wanted to package frida, and [I did](https://github.com/chayleaf/frida.nix/) - but due to all the vendoring I'm not going to maintain it, or put it into nixpkgs; plus the vendoring made the codebase so fickle the package didn't even fully work)
    - I'm aware the Java culture heavily encourages vendoring - all dependencies are distributed in `.jar`s instead of being built from source, *including native code*, because, unfortunately, Java devs tend not to care about packaging, plus vendoring makes sense on Windows. This, however, isn't the case for most languages. For example, in case a Rust crate depends on a C library, it generally uses the system's package manager for finding and linking to the library. *Failing that*, it may or may not use vendored code. In case of C, vendoring is even rarer. Even C#, to my knowledge, allows easy native library replacement.
