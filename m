From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add enableCopyLibGccHack
Date: Thu, 12 Jan 2023 00:11:01 +0000
Message-ID: <210112.c1379642861@nixpkgs.nixlore.dev>
In-Reply-To: <210112@nixpkgs.nixlore.dev>
References: <210112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210112#issuecomment-1379642861
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Asynchronous thread cancellation is generally considered to be a language misfeature -- Java deprecated it 20 years ago and Rust won't let you do it without `unsafe`.

**As explained in my previous comments**

* `pthread_exit()` is not asynchronous and is completely safe
* `pthread_exit()` will also abort if `libgcc_s.so` cannot be found
* Plenty of real-world code uses both functions, as evidenced by the reports of glibc's error message. Therefore we cannot break it.

> The `gcc.libgcc` output becomes a dependency of `glibc`

How does this happen? It is not currently as `libgcc_s.so` is loaded dynamically. And making it so would be an essentially identical situation to this hack where glibc pulls the wrong `libgcc_s.so` into other processes, it would just be stored in a slightly different place.
