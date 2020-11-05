From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pyobjc: Reinit
Date: Thu, 05 Nov 2020 05:54:58 +0000
Message-ID: <102306.c722159379@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306#issuecomment-722159379
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > @SuperSandro2000 Would it make sense to have a separate PR for changes to `apple_sdk.frameworks`?
> > 
> > 
> > To be honest not really. I think those compilation errors only occur if some code paths are used which happened to be when I tried to compile the native code in the python modules.
> 
> The reason why ask is because right now this PR is very big. While it looks good already, I think it may take some time before someone puts in work to review all of it. Do you think it will be possible to factorize the expressions for the python packages using the power of Nix. Right now they have a lot of repeating parts. I think, if the packages were expressed in a more concise way, they would be easier to review/maintain (I do note that you provide an update script, that helps a lot too).
> 
> > Also some frameworks I added where already included in 10.12 but never used by anything and so not included in the list. This makes me think that the list is incomplete even after my additions and maybe will always be incomplete.
> 
> I think we do want to at least add the missing 10.12 stuff.

I don't see that many redundant parts. Patching `darwin.apple_sdk.sdk.version` into `pyobjc_setup.py` could be moved into a setup hook. Maybe also the files should say that they are auto-generated so people are not starting to modify them directly.
