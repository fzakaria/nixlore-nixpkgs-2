From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R is broken on darwin
Date: Mon, 15 Nov 2021 20:16:16 +0000
Message-ID: <146131.c969283254@nixpkgs.nixlore.dev>
In-Reply-To: <146131@nixpkgs.nixlore.dev>
References: <146131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146131#issuecomment-969283254
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a look at the code and I think that the relevant lines are in `tests/Examples/Makefile`:

```Makefile
test-Examples-Recommended: test-Examples-Base
	@$(ECHO) "tools::testInstalledPackages(scope='recommended', types='examples')" | _R_CHECK_FORCE_SUGGESTS_=FALSE $(R_EXE)
```

It calls the  R function [`testInstalledPackage`](https://www.rdocumentation.org/packages/tools/versions/3.6.2/topics/testInstalledPackage) that tests all installed packages. I don't know how to skip the `tcltk` package.
