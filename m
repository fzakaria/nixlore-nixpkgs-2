From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl - add wrapper with output derivation overridable
Date: Wed, 09 Feb 2022 19:05:49 +0000
Message-ID: <158018.c1034098328@nixpkgs.nixlore.dev>
In-Reply-To: <158018@nixpkgs.nixlore.dev>
References: <158018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158018#issuecomment-1034098328
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `makeOverridable` by default would be the nicest solution. You can measure the cost of your original `makeOverridable`-by-default solution by changing the PR back to that and opening "Evaluation Performance Report" in the commit statuses. It's available after ofborg eval completes. [...]

Yeah, that's the first thing i did, but per @grahamc the perf impact was... substantial.  I'd much prefer making it overridable by default if anyone has any clever ideas how to do so _without_ causing massive perf degradation (and i'll even try to implement the ideas if so), but honestly i am not familiar enough with nix internals and perf consequences to have a good idea how to proceed on my own.

I also agree that the current state (having a named wrapper) really doesn't buy us all that much compared to just manually wrapping the fetcher during override where desired.  I actually realized this about 2 minutes after pushing the updated PR, but figured I'd wait to see if people felt similarly or if they found it useful.  I guess that's answered :)

If no one has good ideas on how to fix the perf problems in the original, i think i'll just drop this named-wrapper PR instead.
