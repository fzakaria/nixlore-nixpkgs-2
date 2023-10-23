From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add updater script for `xorg.*` packages
Date: Mon, 23 Oct 2023 08:11:00 +0000
Message-ID: <207978.c1774651100@nixpkgs.nixlore.dev>
In-Reply-To: <207978@nixpkgs.nixlore.dev>
References: <207978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207978#issuecomment-1774651100
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It's tedious to update these packages
> 
> Yeah, but how often do you need to do this?

`git log` says I did it 19 times. None of them was as simple as running `nix-update`. I think none of those should be as tedious. If we look at the past history for the `last year` it was updated 46 times:

```
$ git log --oneline --no-merges --since='last year' tarballs.list | wc -l
46
```

That makes updates weekly on average.

I find the visual view of `tarballs.list` history a good indicator of typical maintenance churn: https://github.com/NixOS/nixpkgs/commits/master/pkgs/servers/x11/xorg/tarballs.list

Those `xorg.*` commits brought `nixpkgs` staleness back on track.

And for completeness the release frequency of a mailing list at a glance (as `nixpkgs` used to lag for quite a while behind upstream):
- 4 releases on October: https://lists.x.org/archives/xorg/2023-October/thread.html
- 4 releases in September: https://lists.x.org/archives/xorg/2023-September/thread.html
- 3 releases in August: https://lists.x.org/archives/xorg/2023-August/thread.html
- ...

> Most of the packages have not changed substantially in 20 years.

I would say the important detail here is if the packages were changed/released or not.

I would not judge the "substance" of the change in the software over so long periods of time. Many things came and went over that time. Especially on a set of 200 packages.

> > It has massive overrides file
> 
> So does `haskellPackages`

I would prefer not to drag into discussion a massive package ecosystem with a dedicated set of maintainers.

> why do you think this is a problem?

It spreads a package definition over multiple files. in `xorg`'s case it has at least 3 files: `tarballs.list`, `default.nix` and `overrides.nix`. Each of them is prone to conflicts. Existing tooling does not know how to update it automatically.

> > Most packages have no maintainer assigned
> 
> Because, again, most of the X.org software have not changed in ages: there's not much to maintain...

You might want to look at the history of a `tarballs.list` file to see the amount of churn it experiences: https://github.com/NixOS/nixpkgs/commits/master/pkgs/servers/x11/xorg/tarballs.list
