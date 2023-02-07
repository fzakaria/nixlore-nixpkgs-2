From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zig 0.10.1: SIGILL on SSE4a instruction insertq
Date: Tue, 07 Feb 2023 20:15:59 +0000
Message-ID: <214356.c1421384989@nixpkgs.nixlore.dev>
In-Reply-To: <214356@nixpkgs.nixlore.dev>
References: <214356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214356#issuecomment-1421384989
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I presume this would be a different from the approach given in #214440?

Yes, `-DZIG_TARGET_MCPU=baseline` is a different approach which would only affect the compiler, not things the compiler builds. (I.e. the compiler would still nondeterministic.)

> If my understanding is correct, that PR attempts to solve it by passing `-mcpu` to `zig build-exe` while this would make it so that the Zig binary itself is less platform-dependent?

#214440 affects the Zig compiler itself too.
