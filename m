From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5-packages.nix: consistently make all libraries with same qt5 version
Date: Sat, 05 Dec 2020 04:12:23 +0000
Message-ID: <102168.c739120267@nixpkgs.nixlore.dev>
In-Reply-To: <102168@nixpkgs.nixlore.dev>
References: <102168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102168#issuecomment-739120267
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about changing a bit the attributes layout to look like this (json5):
> 
> ```js
> qt5 = {
>   // Same as today
>   qtbase = ..
>   // Other qt modules
>   libraries = {
>     // All what was previously in libsForQt5
>   },
>   apps = {
>     // the apps from qt5-applications.nix
>   }
> }
> ```
> 
> And so on, with `qt515` and `qt514` etc.

I don't really like this beacuse, as you rightly pointed out, the distinction between "library" and "application" is flexible.

I suggest the following, which I think is the same as the situation for Python right now:

1. **All** packages that depend on Qt go into `qt-packages.nix`. Basically, taking these changes to the next level.
2. Packages in `qt-packages.nix` get their dependencies from that set _first_, so that they see a consistent set of dependencies.
3. In `all-packages.nix`, we have attributes for the entire `qt-packages.nix` set instantiated with different versions of Qt: `qtPackages5_14`, `qtPackages5_15`, etc. The default version will be `qtPackages5 = qtPackages5_yy`. Hydra will _not_ recurse into these sets.
4. For stand-alone packages (that is: applications) add an attribute to `all-packages.nix` like `konsole = qtPackages5.konsole`. If the package needs to be pinned to a certain version of Qt, the maintainer can do that, too.

I think this would fix the mixed-version problems we have. The one problem: I don't know how to make this work with PyQt packages; they would somehow need to live in two package sets at once. I guess we can leave PyQt in `pythonPackages` (built with all versions of Python) and pin it to a particular version of Qt because all Python packages that depend on Qt should get it through PyQt so there is no risk of mixing versions.
