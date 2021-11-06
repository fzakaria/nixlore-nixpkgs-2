From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-aggregator: 1.8.1 -> 2.10, fix build
Date: Sat, 06 Nov 2021 12:59:18 +0000
Message-ID: <144808.c962448145@nixpkgs.nixlore.dev>
In-Reply-To: <144808@nixpkgs.nixlore.dev>
References: <144808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144808#issuecomment-962448145
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is not going to solve the issue, but should make the log less spammy:
> > ```diff
> > diff --git a/pkgs/development/tools/git-aggregator/default.nix b/pkgs/development/tools/git-aggregator/default.nix
> > index e0e9d61001c..689a5019f73 100644
> > --- a/pkgs/development/tools/git-aggregator/default.nix
> > +++ b/pkgs/development/tools/git-aggregator/default.nix
> > @@ -26,9 +26,11 @@ python3Packages.buildPythonApplication rec {
> >    ];
> > 
> >    preCheck = ''
> > -    export HOME=`mktemp -d`
> > +    export HOME="$(mktemp -d)"
> >      git config --global user.name John
> >      git config --global user.email john@localhost
> > +    git config --global init.defaultBranch main
> > +    git config --global pull.rebase false
> >    '';
> > 
> >    meta = with lib; {
> > ```
> 
> I think this might since the issue is that git 2.33.1 turned the warning into an error... [git/git@031e2f7](https://github.com/git/git/commit/031e2f7ae195069d00d21cde906fce5b0318dbdd)

At least for me, even with the patch applied, rebasing with `master` still fails.

Actually, with `master` merge we know have 3 errors.
