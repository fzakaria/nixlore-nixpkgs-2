From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add enableCopyLibGccHack
Date: Thu, 12 Jan 2023 00:39:08 +0000
Message-ID: <210112.c1379661461@nixpkgs.nixlore.dev>
In-Reply-To: <210112@nixpkgs.nixlore.dev>
References: <210112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210112#issuecomment-1379661461
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**As explained in my previous comments and commits**

- `pthread_**cancel**()` is asynchronous if `PTHREAD_CANCEL_ASYNCHRONOUS` is used.
- if `PTHREAD_CANCEL_ASYNCHRONOUS` is not used, there is no need for stack unwinding, and no need for `libgcc_s`.
- Real-world code rarely, if ever, uses `PTHREAD_CANCEL_ASYNCHRONOUS`.  No examples have been presented in this thread.

We seem to be talking past each other.
