From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: Add infrastructure for native-comp
Date: Mon, 03 Aug 2020 01:37:42 +0000
Message-ID: <93716.c667759661@nixpkgs.nixlore.dev>
In-Reply-To: <93716@nixpkgs.nixlore.dev>
References: <93716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93716#issuecomment-667759661
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@evanrelf after thinking about this more, here's a branch that *seems* to build `libgccjit` and is well on the way towards building the world and then emacs (I'm about halfway through building LLVM right now, all four cores on this machine are sweating). Here's the branch: https://github.com/NixOS/nixpkgs/compare/staging...antifuchs:gccemacs-on-darwin - I hope this helps (and most of all, that it works! We're spending a lot of watts on this)

Update, 12 hours later: The change I posted does compile all emacs-gcc's dependencies, but then compilation of emacs itself fails with
```
checking for dlfunc... no
configure: error: Installed libgccjit has failed passing the smoke test.
You can verify it yourself compiling:
<https://gcc.gnu.org/onlinedocs/jit/intro/tutorial01.html>.
Please report the issue to your distribution.
Here instructions on how to compile and install libgccjit from source:
<https://gcc.gnu.org/wiki/JIT>.
```
