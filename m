From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyobjc: repackage 7.1
Date: Fri, 09 Apr 2021 10:15:55 +0000
Message-ID: <118854.c816580353@nixpkgs.nixlore.dev>
In-Reply-To: <118854@nixpkgs.nixlore.dev>
References: <118854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118854#issuecomment-816580353
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > For parallelising the build at maximum efficiency
> 
> In my experience that does not work that well and it still takes quite a bit to build everything.

This is mostly a handwavy thing; if you take the naive approach of making a single monolithic package then it doesn't work very well, because the pyobjc install.py toposorts everything and then builds it one at a time. Either this approach or yours works much better.

> > as well as allowing subpackages to select only the pyobjc dependencies which they
> > actually need, we package each of the submodules individually, rather than
> > pyobjc as a single coherent unit.
> 
> I think this is the main reason why the first try of this PR failed and there are some packages which only require on of this modules and as you said, we shouldn't bloat them to much.

Yeah, this is right. I think we need to strike a balance, though, between polluting the python3Packages namespace too much and doing something similar to this, where we nest the subpackages. Maybe we want a pyobjc namespace instead.

> > rather than fetching from PyPI
> 
> I think the prebuilds on pypi do not work for us anyway as they use a newer SDK version than we have in nixpkgs.

Right, yeah.

> 
> > which we fix at 10.12
> 
> I tested this back in November when doing this PR myself and giving it any other version lead to strange compile errors and unpredictable errors.

Indeed! The SDK version that we depend on to get the framework headers is 10.12, even though the list of frameworks there is... from 10.9 and then having random sporadic updates.

> Overhaul I think your way is a lot easier to maintain and update than my PR with over a 100 files changed. Great work! 👍🏼

I wish I'd searched for open PRs before starting :P
