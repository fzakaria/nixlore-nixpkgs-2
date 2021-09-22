From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide NSS modules globally, make nscd unnecessary
Date: Wed, 22 Sep 2021 16:26:23 +0000
Message-ID: <138178.c925088564@nixpkgs.nixlore.dev>
In-Reply-To: <138178@nixpkgs.nixlore.dev>
References: <138178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138178#issuecomment-925088564
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> -1 on this, nscd is still the best solution with the fewest problems.

But there _are_ tons of problems at the moment. I had to fix NixOS negatively caching DNS queries breaking a lot of things like browsing whilst switching WiFi in 19.03.  Now suddenly nscd started positively caching again even if we say it not to cache  https://github.com/NixOS/nixpkgs/issues/135888 leading to a lot of surprising behaviour.


> . In general, if you have a libnss_foo that dynamically links against glibc X, you can't load it into the address space of a program that uses glibc Y. 

There's a thread with glibc devs where the devs seem to suggest that this _is_ possible. (This seems to be a thread specifically from glibc to NixOS developers):

https://sourceware.org/legacy-ml/libc-help/2016-12/msg00006.html
https://sourceware.org/legacy-ml/libc-help/2016-12/msg00007.html
Those discussions came from: https://github.com/NixOS/nixpkgs/pull/21150

> To be pedantic the entire interface is completely ABI stable because is relies only
on dlopen/dlsym and falls back to returning internal errors (NETDB_INTERNAL) if
specific required symbols can't be found in the service DSO that is being searched.
Generally this triggers the higher level NSS code to move on to the next service and
the error from the _last_ service in the chain is reported to the caller.
