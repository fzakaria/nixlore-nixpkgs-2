From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] `__cleanAttrs`: Clean packages that don't expose all internals
Date: Tue, 21 Feb 2023 16:19:42 +0000
Message-ID: <217243.c1438756128@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243#issuecomment-1438756128
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Internals are still accessible via overrideAttrs, lib.inspectMkDerivationArgs and pkgs.inputDerivation.
> 
> In `mkDerivation(finalAttrs:` too?

 - `finalAttrs` and `prevAttrs` behave as before, except `finalAttrs.finalPackage` is smaller, as is to be expected because it is defined to match the return value of `mkDerivation`.

 - https://github.com/NixOS/nixpkgs/pull/211685 sets more precedent for extending `finalAttrs` with more special attributes is useful and/or necessary, so I can imagine adding the complete `drvAttrs` there, if not cost prohibitive for some reason. I think this would be an extra feature that does not have to be implemented here.

> Do we want to make `cleanAttrs` opt-out any time soon (with perhaps defaults for allowing `pname`, `version`, and `src` to passthru), or will it take a lot of effort (do a lot of things in-tree depend on internal attrs)?

I don't think we'll do this anytime soon, if at all. Applying that change too soon would mean that we fail to pay attention to the actual usage of some packages' attributes, which would be bad for users. `cleanAttrs` may never be suitable for being enabled by default in `mkDerivation`, but a successor to `mkDerivation` may enable it by default or its only behavior. The existence of `cleanAttrs` provides an anchor point for conversations about such a successor, and helps with experimentation.
