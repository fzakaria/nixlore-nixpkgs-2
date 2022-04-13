From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.niwidgets: init at 0.2.2
Date: Wed, 13 Apr 2022 16:38:55 +0000
Message-ID: <168423.c1098263267@nixpkgs.nixlore.dev>
In-Reply-To: <168423@nixpkgs.nixlore.dev>
References: <168423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168423#issuecomment-1098263267
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Also looking at the OfBorg failures for darwin and linux, it looks like the the test directory is read only during check phase where the test suite is attempting to create files. Any suggestions for how to work around this (it doesn't seem to be the case when I build locally, don't know if this is CI or NixOS or something weird about my set up)
> > 
> > 
> > See my above comment about setting `$HOME`. Not sure why the tests pass on your machine, though - they should not (irrespective of NixOS or not).
> 
> If the issue is $HOME is unset and the tests are trying to write there, It's possible I forgot to build purely at some point and have been hitting the cached version. This seems like this has nothing to do with `pythonImportsCheck` though, should break the normal check phase though.
> 
> > > Build failures under 310 seem to be the use of `collections.Mapping`, which is now `collections.abc.Mapping`
> > > This has been fixed in the github version but hasn't made it to pypi yet (currently release was 0.5.2 from 2019, github is tagged at 0.6.0-alpha10), happy to migrate to the github version if this is a blocker.
> > 
> > 
> > You should set `disabled = pythonOlder "..."` in general, and for this package you can either update to the GitHub version or set `meta.broken = ...`.
> 
> It would be disabling pythonNewer I think, meta.broken would be annoying because the package isn't broken, it just isn't compatible with 310 (yet). I think switching to the github version should be ok - I'll give that a go.

Sorry, what I meant was that you should additionally add the lower bound for these packages (even if they're lower than what Hydra builds).

Switching to the Github version is probably fine but I'd be happy to have the non-alpha version with `meta.broken` set -- it's a fairly common idiom in `python-modules`.
