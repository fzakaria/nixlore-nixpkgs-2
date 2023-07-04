From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Embedded target triplets (system, config) are used and interpreted incorrectly
Date: Tue, 04 Jul 2023 23:25:33 +0000
Message-ID: <165836.c1620825685@nixpkgs.nixlore.dev>
In-Reply-To: <165836@nixpkgs.nixlore.dev>
References: <165836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165836#issuecomment-1620825685
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is somewhat important, since autotools prefixes
the OS with a modifier (the kernel) if it is given, whereas nixpkgs will postfix the kernel with a modifier
(the ABI). This is probably the biggest divergence I could make out philosophically, although in practice
I don't know of any cases where it produces problematic results.

Yes this is the big difference. We do it the LLVM way. GNU config is alone in the other way. I think the LLVM way is winning. I am trying to think of ways to teach GNU config the LLVM way while still passing existing tests.

TBH, I wouldn't be surprised if the difference came from `linux-gnu` being interpreted as GNU but Linux, or Linux + glibc :D.
