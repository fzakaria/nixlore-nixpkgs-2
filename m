From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc won't bootstrap on aarch64-linux anymore
Date: Tue, 06 Oct 2020 04:41:34 +0000
Message-ID: <97407.c704023085@nixpkgs.nixlore.dev>
In-Reply-To: <97407@nixpkgs.nixlore.dev>
References: <97407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97407#issuecomment-704023085
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry if this will sound somewhat negative. But let's try to provide some insight:
(a) ghc is very sensitive to any form of stripping or binary changes due to it's tables next to code feature, which essentially puts blobs of meta information right in front of function entry points.
(b) ghc's rts on aarch64 has currently severe correctness issues due to the weak memory model. This will be rectified in HEAD soon'ish, and we may get around back porting those fixes; my advice would be to not use ghc on aarch64 for anything critical, unless you constrain yourself to use at most one core at any time.
(c) we'll soon have a proper native code gen for aarch64, which will reduce closure size, and compilation time significantly at a minor runtime performance penalty. 

For reference, here's the patchset for 8.6.5 that brings 8.6.5 to a somewhat acceptable state on aarch64: https://github.com/input-output-hk/ghc/compare/ghc-8.6...release/8.6.5-iohk
