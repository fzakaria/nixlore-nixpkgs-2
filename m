From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: `ensure`-style options in NixOS modules
Date: Thu, 13 Apr 2023 10:10:17 +0000
Message-ID: <206467.c1506704972@nixpkgs.nixlore.dev>
In-Reply-To: <206467@nixpkgs.nixlore.dev>
References: <206467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206467#issuecomment-1506704972
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the alternative if we don't have `ensure*` options? Configure that state manually? :scream: 

Putting in the effort and making the module implementations **more stateful**, just like `mutableUsers`.

Nix isn't magic. Stateless or declarative doesn't mean no state. What Nix does is it reduces the *deployed software* variables (from traditional package management entropy) into a single variable: a profile. It does not magically reduce the other variables; that would be called "catastrophic data loss".

If NixOS only manages the profile, we've done a shit job. And that's ok. This is OSS, and something is better than nothing, but damn. We take away control over individual services by making the whole system software into a single variable, but then we don't help out with the actual setup and migrations? How's that supposed to be any better?

Now it's not all bad. We do have a good example: `mutableUsers`, and we could probably come up with some guidelines for how to deal with *actually interesting* state. And we have this amazing tool called the NixOS test framework. We can TDD the shit out of this problem.
