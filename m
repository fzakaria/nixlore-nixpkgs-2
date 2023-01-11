From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add enableCopyLibGccHack
Date: Wed, 11 Jan 2023 23:19:17 +0000
Message-ID: <210112.c1379605853@nixpkgs.nixlore.dev>
In-Reply-To: <210112@nixpkgs.nixlore.dev>
References: <210112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210112#issuecomment-1379605853
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not quite the correct explanation, glibc itself does the abort and the application cannot stop it from happening in any way. You can see `expect` printing the message in strace to a presumably-already-closed fd. This also all applies to `pthread_exit()` which is a more reasonable call, and some stack unwinding support logic.

If you simply Google `libgcc_s.so.1 must be installed for pthread_exit to work` then you see this error has popped up in quite a wide variety of programs and scenarios, so I don't believe it's true that these pthread calls are used "very infrequently". I just provided that example as an easy trigger within nixpkgs. But the fact that it can show up anywhere is scary and I don't have a good solution. Nor to what happens if you mix compilers.

I don't think adding the extra output is a bad solution, but it will then require a hack to GCC to link it into every program which uses pthreads or even glibc to be safe. It is also probably smart to update the comment in nixpkgs to the current state of the problem.
