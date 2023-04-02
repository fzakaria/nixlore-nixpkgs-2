From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: Update Darwin bootstrap files
Date: Sun, 02 Apr 2023 14:22:10 +0000
Message-ID: <222717.c1493349933@nixpkgs.nixlore.dev>
In-Reply-To: <222717@nixpkgs.nixlore.dev>
References: <222717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222717#issuecomment-1493349933
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My apologies for the slow reply. I meant to reply earlier but got sidetracked.

> * What further updates to bootstrap-tools would help along experimentation in those areas, and which are not yet on `master`?

The current state of `master` should be sufficient. What I need is parity between aarch64-darwin and x86_64-darwin because I’m trying to build the `stdenv` on x86_64-darwin using the same SDK that’s used on aarch64-darwin.

One thing I’d like to explore is using the linker in LLVM instead of `cctools` (since Apple seems to have stopped supplying source updates), but I wouldn’t add it to the bootstrap-tools proactively.

>   * I understand the `pbzx` stuff is already in, and it just needs an upload?

Correct.

>   * Are updates to Clang or the SDK components we package inside bootstrap-tools helpful in any way? (Not sure what the minimum Clang is to bootstrap a 13.0 SDK stdenv, for example. But maybe we simply don't know yet.)

That would also result in a bump in the clang used in the `stdenv` in the regular SDKs?

You’re right that we don’t know what clang is needed to bootstrap the 13.0 SDK. I wouldn’t proactively bump clang just for that, though there may be other reasons to do it (that don’t come to my mind but others might have).

> * Is there any benefit to doing this within the 23.05 release window?

The separate bootstrapped `stdenv` stuff seems unlikely for 23.05, so I wouldn’t try to make the release window just for that. I also think we’ve usually held off making changes this close to the release window in the past, so it might be something to target for 23.11.
