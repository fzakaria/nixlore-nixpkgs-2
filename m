From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add enableCopyLibGccHack
Date: Wed, 11 Jan 2023 22:08:45 +0000
Message-ID: <210112.c1379548795@nixpkgs.nixlore.dev>
In-Reply-To: <210112@nixpkgs.nixlore.dev>
References: <210112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210112#issuecomment-1379548795
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To me the crime is not that there is a `libgcc_s.so`

The crime is that `pthread_cancel()` exists.  Killing threads, if it is even allowed at all, is a language feature not a quasi-system-call.

> (as keeping a copy in glibc is a convenient way to make sure glibc always has it and avoid increasing everybody's closure size by referencing GCC's libraries),

The solution to the closure size concern is to move `libgcc` into its own output of `gcc` and reference it.  Copying like this defeats a lot of Nix's sanity checks.
