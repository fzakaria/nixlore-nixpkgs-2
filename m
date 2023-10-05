From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: ignore global and user git config
Date: Thu, 05 Oct 2023 12:34:31 +0000
Message-ID: <256628.c1748809554@nixpkgs.nixlore.dev>
In-Reply-To: <256628@nixpkgs.nixlore.dev>
References: <256628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256628#issuecomment-1748809554
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @alyssais 👋🏼 
I have bad news for you. This change breaks fetching private repos which use the netrc phase because it changes $HOME but that also means private was always broken with LFS so this is also a good thing that we uncovered this bug!


```
+ git remote -v
origin  https://github.corp/repo.git (fetch)
origin  https://github.corp/repo.git (push)
+ cat /build/nix-prefetch-git-tmp-home-eBinifafml/.netrc
cat: /build/nix-prefetch-git-tmp-home-eBinifafml/.netrc: No such file or directory
+ git fetch --all
fatal: could not read Username for 'https://github.corp': No such device or address
```

but the netrc files is written to /build/.netrc by this https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgit/default.nix#L89-L94 and this https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgithub/default.nix#L33-L43

If anyone proposes a fix before me, please ping me and I can test it with a really special github enterprise.
