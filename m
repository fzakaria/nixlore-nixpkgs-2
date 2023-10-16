From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] setuptools-scm: add setup hook for version and sources inclusion
Date: Mon, 16 Oct 2023 11:34:56 +0000
Message-ID: <229460.c1764278013@nixpkgs.nixlore.dev>
In-Reply-To: <229460@nixpkgs.nixlore.dev>
References: <229460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229460#issuecomment-1764278013
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we add the same setup hook for hatch-vcs ?

Yes. See https://github.com/ofek/hatch-vcs#version-source-environment-variables.

> This is also not compatible with 5b90f7a

Those cases can be fixed with:

```nix
SETUPTOOLS_SCM_PRETEND_VERSION = "1.2.3"; # or the version you want
```

... which is exactly how that would be handled until today. So I don't see an incompatibility here. Just a lack of comfort, but not worse that what we had.



> It would also be really cool if you could include a treewide commit cleaning up SETUPTOOLS_SCM_PRETEND_VERSION.

The patch is backwards compatible, so this shouldn't be needed in reality. However, I could add PR that later.

I don't want to add that into this PR because I'll be getting merge conflicts very often.
