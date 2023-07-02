From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `mbuffer`: cross-compiled libgcc_s.so.1 must be built with glibc headers for pthread_cleanup_push() to work
Date: Sun, 02 Jul 2023 04:19:23 +0000
Message-ID: <213453.c1616350184@nixpkgs.nixlore.dev>
In-Reply-To: <213453@nixpkgs.nixlore.dev>
References: <213453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213453#issuecomment-1616350184
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I think I know what it is.

We can compile a `libgcc` without `glibc`, but it won't have an unwinder.  We need to pass the glibc headers to the `gcc` build in order to get one of those.
