From: "rafaelsgirao" <rafaelsgirao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayfx: Add swayfx-wrapped
Date: Tue, 20 Jun 2023 10:33:40 +0000
Message-ID: <234243.c1598524549@nixpkgs.nixlore.dev>
In-Reply-To: <234243@nixpkgs.nixlore.dev>
References: <234243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234243#issuecomment-1598524549
X-GitHub-Login: rafaelsgirao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay on replying :slightly_smiling_face: 

You're right @RicArch97 : I didn't notice the `programs.sway` module wasn't overriding the package passed through `programs.sway.package` ( slightly related, but I noticed the equivalent home-manager module also doesn't ).

I feel like fixing that behaviour should be a different PR from this one, though. (One I'll gladly make when we achieve a wrapped swayfx package :) )

> Wouldn't it be easier to just do the following (...)

I simply tried mirroring the approach implemented in the `sway-unwrapped` and `sway` packages with minimal difference.

I see where your going with this code snippet, but I couldn't get to work. Specifically, I tried hammering a `swayfx-wrapped` package (tried both my approach and yours), and tried to do the following:

```text
programs.sway.package = 
let
swayfx-wrapped = pkgs.callPackage (...) (both my approach and yours)
in
swayfx-wrapped.override { ("copy of the override made in the official module to defaultSwayPackage" ) }
(...)
```
But as a result I was getting the `sway` binary directly in my path instead of getting the bash wrapper. I even made sure to force `baseWrapper` to true as a sanity check. (The binary definitely comes from the `symlinkJoin` package... )

I'm not sure what I'm doing wrong and would appreciate some feedback, since I understand you've said you tried preparing something similar for yourself.

Thanks!
