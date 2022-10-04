From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: default withLibBPF to false if isMips64
Date: Tue, 04 Oct 2022 09:12:37 +0000
Message-ID: <194149.c1266642211@nixpkgs.nixlore.dev>
In-Reply-To: <194149@nixpkgs.nixlore.dev>
References: <194149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194149#issuecomment-1266642211
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there anywhere upstream it would make sense to report this?

That's a good question.

- The glibc people noticed this problem [way back in 2011](https://sourceware.org/pipermail/libc-ports/2011-June/001959.html) and consider it to be a clang/llvm bug.  I am inclined to agree.
- [clang has the `_MIPS_SZPTR` builtin](https://github.com/llvm/clangir/blob/3af9cb5375084541165b4b63d36e3798801c95ab/clang/lib/Basic/Targets/Mips.cpp#L185) and seems to have had it since before they switched to git.

So now I'm thinking that this is actually a nixpkgs bug -- that we're not invoking clang in a way that tells the frontend to make the mips builtins available, even if the backend is emitting mips binaries.  Or at least we aren't tricking systemd's build machinery into doing that.

I'm draftifying this while I try to figure that out.  Maybe we can leave `withLibBPF` enabled.
