From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: upgrade aarch64-linux default from 9 to 11
Date: Sun, 23 Oct 2022 03:53:13 +0000
Message-ID: <167726.c1287997038@nixpkgs.nixlore.dev>
In-Reply-To: <167726@nixpkgs.nixlore.dev>
References: <167726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167726#issuecomment-1287997038
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, it looks like the problem with `dejagnu` is not that the tests fail, but that the `expect` tool it uses for testing itself aborts during shutdown. I briefly investigated with GDB and the abort occurs as a result of `pthread_exit()` calling `__libc_fatal()`.

This suggests there's still something fundamentally wrong with the approach proposed here.
