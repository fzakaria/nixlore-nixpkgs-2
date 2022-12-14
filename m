From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_18-bin: add darwin support
Date: Wed, 14 Dec 2022 11:39:00 +0000
Message-ID: <205584.c1351098443@nixpkgs.nixlore.dev>
In-Reply-To: <205584@nixpkgs.nixlore.dev>
References: <205584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205584#issuecomment-1351098443
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue 13 Dec 2022, Weijia Wang wrote:
>
> @wegank pushed 1 commit.
>
> 2ac503f38a5460c64011cff27515668f57c18489  julia_18-bin: add darwin support

If you read the surrounding upstream code that you linked, you will see that the cleaner and more stable way to disable the tests that require networking is to set `JULIA_TEST_NETWORKING_AVAILABLE` [1].

[1]: https://github.com/JuliaLang/julia/blob/0fbe56e35e98c606665edeec75412afb5d5bd2fb/test/choosetests.jl#L178-L202

I am still puzzled as to why there is no need to work around this on Linux [2]. Is the Darwin sandbox somehow inferior or different? Is this an upstream bug in terms of network detection that should be reported?

[2]: https://paste.sr.ht/~ninjin/95bd044a20cde5f3bfe552ecb7a571003d1aa6ab

Related question, are you not adding yourself as a maintainer?
