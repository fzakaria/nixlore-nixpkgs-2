From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.inspect.patterns.isGnu: init
Date: Fri, 20 Aug 2021 12:46:47 +0000
Message-ID: <134798.c902666059@nixpkgs.nixlore.dev>
In-Reply-To: <134798@nixpkgs.nixlore.dev>
References: <134798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134798#issuecomment-902666059
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`isGlibc` would be less accurate, because this also returns true for mingw, which also uses the GNU ABI.  So actually the example I gave was misleading, and that should be a `libc == "glibc"` check.

I can see what you mean about the problem with the `is*` attributes, but I think it's worth it for the readability and easiness they provide.  Ultimately, the problems we have with portability mostly come down to people not thinking about what all the combinations are, and the `is*` functions are useful in that they do at least let you see a bit list of possibility, and they protect against string comparisons which could end up with typos that mean they'll never work correctly, etc.

What do you think?
