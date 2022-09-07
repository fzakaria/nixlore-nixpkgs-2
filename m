From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.05] emacs: use withPgtk option more
Date: Wed, 07 Sep 2022 10:53:18 +0000
Message-ID: <189939.c1239230562@nixpkgs.nixlore.dev>
In-Reply-To: <189939@nixpkgs.nixlore.dev>
References: <189939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189939#issuecomment-1239230562
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don't understand why this is causing Darwin rebuilds? Any ideas?
> 
> Since `withGTK3` defaults to true on this branch, I'm guessing it's this line:
> 
> https://github.com/leungbk/nixpkgs/blob/43354079bcf9f9aef863cc1c23d70eaca11db3fa/pkgs/applications/editors/emacs/generic.nix#L139
> 
> edit: no wait, that wouldn't explain why Darwin rebuilds were triggered on the PR targeting `master` though...

I thought about this more and looked at the x86 Darwin log (https://logs.nix.ci/?key=nixos/nixpkgs.189929&attempt_id=5d961d1e-c6b7-4c56-98b7-458ae6a090d0) for the other PR targeting master, where some of the default arguments to the `emacs/generic.nix` expression are different. The corresponding GitHub label says that 1-10 rebuilds occurred for Darwin, but I don't see anything in the log that can be reasonably described as a rebuild; the Emacs package itself seems to be unchanged, while the test doesn't run because of a failed assertion. Does the non-running test from that other PR count as a rebuild?

The different default I mentioned before would explain why there are *more* rebuilds here on the stable branch, though if there is a non-trivial rebuild for Darwin that occurs in both branches, then I still can't explain it.
