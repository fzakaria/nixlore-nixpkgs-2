From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Fri, 25 Nov 2022 20:17:45 +0000
Message-ID: <201798.rc1032673727@nixpkgs.nixlore.dev>
In-Reply-To: <201798.rc1027231600@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev> <201798.rc1027231600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#discussion_r1032673727
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sapling/default.nix b/pkgs/applications/version-management/sapling/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +      ln -s ${decorator} decorator-5.0.9-py3-none-any.whl
> +      ln -s ${pickleshare} pickleshare-0.7.5-py2.py3-none-any.whl
> +      ln -s ${Pygments} Pygments-2.9.0-py3-none-any.whl
> +      ln -s ${traitlets} traitlets-4.3.3-py2.py3-none-any.whl
> +      ln -s ${six} six-1.16.0-py2.py3-none-any.whl
> +      ln -s ${ipython_genutils} ipython_genutils-0.2.0-py2.py3-none-any.whl
> +      ln -s ${ipdb} ipdb-0.13.9.tar.gz
> +      ln -s ${Cython} Cython-0.29.26.tar.gz )

> Part of the problem is that we're going to need continuous integration and testing with upstream's builds in order to make sure this works,

Yes, like for *any* other program in nixpkgs which is not using upstreams vendored dependencies (which no program should) and where upstream does not have really tight version ranges which has its own problems.

> I know Nix is a build paltform

yes and nixpkgs is a package collection that is comparable to the ones used by apt and rpm and using such hacks would be completely unacceptable for the main repository. 

If you need something that "just works" then upstreaming to nixpkgs might not be the option you are searching for for packages like sapling that have such a horrible build process. 

> I know I sound very bitter but I see this attitude repeatedly where PR creators are punished for their attempts. OP has a working binary, great, lets go with it. I am all for maintainability but hey, there are no spaces at the end of newline so that should be good enough!

nixpkgs has a higher standard then things working. Otherwise managing security patches would be impossible. If this is the best solution we have right now then I'd rather not have sapling.

I just skimmed through @thoughtpolice posts but this PR should have not be merged in this state and I am voting for reverting it rather than having this compromise.
