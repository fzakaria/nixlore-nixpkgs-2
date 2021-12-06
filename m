From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Mon, 06 Dec 2021 14:58:28 +0000
Message-ID: <124556.c986853548@nixpkgs.nixlore.dev>
In-Reply-To: <124556@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#issuecomment-986853548
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bergkvist hi i just had a look at this after @roberth sent me this PR because of a completely different topic. I am really interested in getting this in, but i would change a few things.

- how about making the golden tests not compare actual source code but test the *effect* on the wrapped binary/script: this way we would not need to change *all the tests* on every single change. Also, we want to test if the *effect* that the wrapper has on the wrapped app is correct - users don't care about the C code as long as it's correct.
- ~~what do you think about splitting the C-code generating script: have a script that only emits the generated code, and have another script compile it. this would make it easier to feed the output to static analysis, add sanitizers for tests builds etc. etc., i don't think that the script needlessly mixes multiple concerns right now.~~ i realized it is already mostly like this
- can we plz use `set -euo pipefail` in all bash parts?

in order to facilitate communication maybe drop me a message on matrix (i'm jonge there).
