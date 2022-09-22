From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_18: init at 1.8.1
Date: Thu, 22 Sep 2022 04:49:20 +0000
Message-ID: <191926.c1254524339@nixpkgs.nixlore.dev>
In-Reply-To: <191926@nixpkgs.nixlore.dev>
References: <191926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191926#issuecomment-1254524339
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue 20 Sep 2022, Nick Cao wrote:
> 
> All of them except the skipped few.
> 
> > 1. Should we not lift in Arch’s patches into our own repo?
> 
> `fetchurl` works just fine.

I agree, but it makes it much more difficult for people like me to review the patches. If we have them in our repository this will be easier, but I am not likely to act as a maintainer for the source build, so feel free to ignore me. I would be more comfortable with `fetchurl` if they came from an official upstream source rather than Arch which, as I said earlier, is not known to package Julia very well.

> > 3. Why are we skipping tests for ...
> 
> These tests are either checking for hard-coded version numbers, or looking for a non-existent vendored copy of CA certificates.

Got it, thank you for confirming. Now that you mention it I do recall these tests. My opinion is that it is “cleaner” to patch them out with ***@***.***_skip` as that will make it clearer if additional (actually relevant) tests are introduced upstream, but this is not a hill I will die on.

> > them swapping up pieces such as Julia’s patched LLVM without understanding the implications. 
> 
> I see a bunch of warnings when compiling with our upstream LLVM, there sure could be minor issues, but given that using any system library is already giving us an unsupported build and the tests are passing, I would not be bothered with this too much.

This is a difficult question for me to answer, all I know is that I want to make sure that our users can rely on our packages to produce the correct results and Julia is a complex beast of a package. @ararslan: You are still the Julia release manager, correct? Do you have the cycles to provide an opinion on what we allow Julia to vendor and not for the packaging here?
