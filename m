From: "pbar1" <pbar1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Tue, 22 Nov 2022 18:07:47 +0000
Message-ID: <201798.c1324063077@nixpkgs.nixlore.dev>
In-Reply-To: <201798@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#issuecomment-1324063077
X-GitHub-Login: pbar1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Basically looks good to me, assuming we're all on board with the Rust and Python stuff going on here. I could make one or two minor nits but it isn't worth it honestly.
> 
> It would also be nice to support Darwin but I suspect that will just add even more complexity, so we'll just save it for when we need it and someone adds it.

@thoughtpolice Nit away! I'd love the feedback, part of the learning process and I'd like this package to be as maintainable as possible.



> > ```
> > abort: No such file or directory: /nix/store/kjlzi41rbd36gq78h0balmwqk8fmd0gj-python3.10-sapling-0.1.20221118-210929-cfbb68aa/lib/python3.10/site-packages/edenscm/commands/../../edenscm-isl/run-isl
> > ```
> 
> Ugh, actually this is rough and worth fixing IMO. The web interface is literally the best part of the whole thing, it's incredible. Maybe I can patch this in myself...
> 
> If it's ridiculously complex to add to the package I guess we can hold off. But if it's a _little_ complex, it might be worth it now. The web interface really is that good.

This should be fixed for sure before merging - it was working in the initial iteration of this package (when I used `autoPatchelfHook` on the deb). The error doesn't look too arcane, hopefully just a hardcoded path (🤞).

re: Darwin support - yeah, I also really want to get this working as there is an official macOS build (Homebrew) which would be nice to have parity with. I believe the issue (and fix) is the same as is referenced in this PR comment: https://github.com/PyO3/setuptools-rust/issues/106#issuecomment-777418057. If someone knows how to inject these build flags into the derivation, that may help get the macOS build off the ground.
