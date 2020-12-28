From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.astropy: unbreak
Date: Mon, 28 Dec 2020 06:43:21 +0000
Message-ID: <107770.c751600660@nixpkgs.nixlore.dev>
In-Reply-To: <107770@nixpkgs.nixlore.dev>
References: <107770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107770#issuecomment-751600660
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jonringer: Comments addressed in force push.
> 
> It appears that the package isn't advertising its version number correctly, which is causing at least one of the downstream packages to fail (astroquery).
> 
> ```
> [nix-shell:~/nixcfg/debug]$ python -c 'from importlib import metadata; print(metadata.version("astropy"))'
> 0.0.0
> ```
I think it uses setuptools-scm to get the version from git tags.
You need to export it as an environment variable during the build. You can achieve this by adding 

```nix
SETUPTOOLS_SCM_PRETEND_VERSION = version;
```

to the expression: https://pypi.org/project/setuptools-scm/
