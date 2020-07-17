From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sile: 0.10.4 -> 0.10.9
Date: Fri, 17 Jul 2020 15:49:30 +0000
Message-ID: <92152.c660182374@nixpkgs.nixlore.dev>
In-Reply-To: <92152@nixpkgs.nixlore.dev>
References: <92152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92152#issuecomment-660182374
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are an excellent developer. I have a few things to say:

1. I think `--with-examples` isn't necessary, and it's a bit hard to IMO to decide in what "output" to put them. Besides that, using `--with-manual` instead of that `postInstall` is a good idea, +1 on supplying this configure flag.

2. Our community is running a bot that automatically updates packages according to GitHub & GitLab releases, (for packages that are sourced from GitHub). It's called @r-ryantm and thanks to him, we are in the top chart here:

https://repology.org/repositories/statistics/newest

In order for sile to get updated automatically by the bot, (from experience it usually takes no more then a day or two), you need to use `fetchFromGitHub` which should look like this:
```
  src = fetchFromGitHub {
    owner = "sile-typesetter";
    repo = "sile";
    rev = "v${version}";
    sha256 = "1pba21ys6mv3fwxj8sri21biq8vkc58cnjjzmgr7pd1cb6scwad6";
  };
```
The subtlety here is that this fetches a tarball from the commit referenced as `v${version}` and not the release "tarball" that you post on your releases page. Using this fetch method fails for sile because of:
```
automake: error: cannot open < Makefile-distfiles: No such file or directory
```
I wish it was possible for you to change a bit your releases procedure so that pure git sources could be used to build sile.

3. Although you are not a NixOS user, we could still add you to the maintainers list, and then @r-ryantm should cc you when it opens the PR for the update. It will invite you to test the update, but naturally that won't be relevant though it may still benefit you to know the update is ready on our end. If you'd like to do that, you can add a commit to the PR with the text:
```
maintainers: add @alerque 
```
And add a line to sile's meta attribute (usually it's being put right below the homepage):
```
    maintainers = with maintainers; [ alerque ];
```
4. Even with the release tarball you have for 0.10.7, I notice you require automake1.15 while 1.16 is out:
```
/build/sile-0.10.7/missing: line 81: automake-1.15: command not found
WARNING: 'automake-1.15' is missing on your system.
         You should only need it if you modified 'Makefile.am' or ....
```
But that's no big deal, we could switch to automake1.15.

5. It's a bit unfortunate that you've had time to put out a new release and we still haven't merged this update here. I'm not a permitted to commit to Nixpkgs so I can't help a lot. There's a new bot we are testing now, it's called [marvin-mk](https://github.com/timokau/marvin-mk2) and it's purpose is to make PRs' management expressive and verbose. Anyway, don't mind much the details, the point is that we'll might be able to get some attention if _you_ (If I'll do it it won't help, see [this](https://github.com/timokau/marvin-mk2/issues/68)) will write in a comment:

> /marvin opt-in
