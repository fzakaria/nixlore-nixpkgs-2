From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: fixup awk references
Date: Tue, 07 Jul 2020 08:20:02 +0000
Message-ID: <92229.c654682802@nixpkgs.nixlore.dev>
In-Reply-To: <92229@nixpkgs.nixlore.dev>
References: <92229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92229#issuecomment-654682802
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm against wrapping `fish`'s `PATH`.

Well it could be done in such a way that any externally specified binaries are preferred (by postfixing). Also the current state is, that we patch in `cut` from `coreutils`, so it will be in the closure anyway (even if its not used for the other binaries). But yes, that also has some drawbacks.
 
> Even if we add `coreutils` to the `fish` module's package list, what about people on non-NixOS who don't have access to NixOS modules? We can't enforce this this way.

They would use whatever their distro / setup gives them. I agree its not a perfect solution either.

> The current situation of `fish` isn't ideal, but wrapping is not the solution. My plan is to, someday in the future, hack up a bash script similar to what you have above that generates a patch that can be run through `substituteAll`, which would allow us to remove all of the nasty `sed`ing. Maybe a first step would be doing this by hand, and attempting to script it later.

As far as automating it goes, I am totally in favor of that = )

Still I think should go with `sed`-ing for things like `awk` for the time being. Its not even in `coreutils` and somewhat rarely used these days, so it may very well be missing on some systems..
