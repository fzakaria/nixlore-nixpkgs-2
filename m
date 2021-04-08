From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyobjc: repackage 7.1
Date: Thu, 08 Apr 2021 22:08:40 +0000
Message-ID: <118854.c816262405@nixpkgs.nixlore.dev>
In-Reply-To: <118854@nixpkgs.nixlore.dev>
References: <118854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118854#issuecomment-816262405
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For parallelising the build at maximum efficiency

In my experience that does not work that well and it still takes quite a bit to build everything.

> as well as allowing subpackages to select only the pyobjc dependencies which they
actually need, we package each of the submodules individually, rather than
pyobjc as a single coherent unit.

I think this is the main reason why the first try of this PR failed and there are some packages which only require on of this modules and as you said, we shouldn't bloat them to much.

> rather than fetching from PyPI

I think the prebuilds on pypi do not work for us anyway as they use a newer SDK version than we have in nixpkgs.

> which we fix at 10.12

I tested this back in November when doing this PR myself and giving it any other version lead to strange compile errors and unpredictable errors.

Overhaul I think your way is a lot easier to maintain and update than my PR with over a 100 files changed. Great work! 👍🏼
