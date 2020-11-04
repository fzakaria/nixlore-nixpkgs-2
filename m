From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pyobjc: Reinit
Date: Wed, 04 Nov 2020 01:21:06 +0000
Message-ID: <102306.c721459516@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306#issuecomment-721459516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 Would it make sense to have a separate PR for changes to `apple_sdk.frameworks`?

To be honest not really. I think those compilation errors only occur if some code paths are used which happened to be when I tried to compile the native code in the python modules.

> I suppose, we would want some of the authors of that code to look at your changes, but they might not be as interested in the new python packages.

It does not make sense if no packages are compiled against those files. Without the code in the python modules the errors I encountered don't happen. I could move those includes into the python modules which is probably not a great idea because the errors don't happen in the python package but in the frameworks. Probably many more are incomplete and are missing dependencies but this will only be noticed if we compile more programs against them.

> Also, I have a question: does this add frameworks only available beyond the 10.12 SDK?

Yes. I added comments to them to clarify that. I didn't want to exclude those python modules and start adding them when switching to apple sdk 13, 14 or 15. I think this also makes adding anything compiled against those modules easier because you can look them up that they are currently not included and mark a package broken until we use that SDK version. It also makes future PRs which switch to newer sdk versions (#101940) a little bit smaller.

Maybe we should move them to the end of the file or throw an error if you try to use them. I am not sure which is the best solution here.

Also some frameworks I added where already included in 10.12 but never used by anything and so not included in the list. This makes me think that the list is incomplete even after my additions and maybe will always be incomplete.
