From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_18: init at 1.8.1
Date: Tue, 20 Sep 2022 08:55:00 +0000
Message-ID: <191926.c1252045540@nixpkgs.nixlore.dev>
In-Reply-To: <191926@nixpkgs.nixlore.dev>
References: <191926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191926#issuecomment-1252045540
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the test suite passing?

All of them except the skipped few.

> 1. Should we not lift in Arch’s patches into our own repo?

`fetchurl` works just fine.

> 2. `sanity.patch` should probably be split into separate patches akin to what we have for 1.0, 1.5, etc.

I would take care of that, and give them better names.

> 3. Why are we skipping tests for ...

These tests are either checking for hard-coded version numbers, or looking for a non-existent vendored copy of CA certificates.

> 4. I think the correct value for `installCheckTarget` is `testall`

Let me check it again.
Update: yes, it should be `testall` according to upstream documentation.

> 5. I seem to recall that you need `dontStrip = true` to not break backtraces.

I'm not sure what the backtrace should look like, I would compare it with the ones from the binary distribution.
Update: the backtraces are indeed broken.

> them swapping up pieces such as Julia’s patched LLVM without understanding the implications. 

I see a bunch of warnings when compiling with our upstream LLVM, there sure could be minor issues, but given that using any system library is already giving us an unsupported build and the tests are passing, I would not be bothered with this too much.
