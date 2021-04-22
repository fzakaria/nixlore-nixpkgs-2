From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 15.2.10 -> 16.2.1
Date: Thu, 22 Apr 2021 17:40:49 +0000
Message-ID: <120071.c825054077@nixpkgs.nixlore.dev>
In-Reply-To: <120071@nixpkgs.nixlore.dev>
References: <120071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120071#issuecomment-825054077
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Should we add the pyOpenSSL dep so restful works? Otherwise, things seem to work.
> 
> My expectation would have been that this was fixed with #118724 .

Yeah, I think something weird has happened:

> `[lukegb@blade-janeway:~]$ cat $(which ceph)`
```shell
#! /nix/store/jdi2v7ir1sr6vp7pc5x0nhb6lpcmg6xg-bash-4.4-p23/bin/bash -e
export PATH='/nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/bin:/nix/store/zvkp1n4nbznqq1r3aw6wrvka4rx195a1-ceph-16.2.1/bin:/nix/store/znfxmr3ijbsfgjd3766wh517n5hlr7nl-python3-3.8.8-env/bin'${PATH:+':'}$PATH
export PYTHONNOUSERSITE='true'
exec -a "$0" "/nix/store/zvkp1n4nbznqq1r3aw6wrvka4rx195a1-ceph-16.2.1/bin/.ceph-wrapped"  "$@"
```

> `[lukegb@blade-janeway:~]$ head "/nix/store/zvkp1n4nbznqq1r3aw6wrvka4rx195a1-ceph-16.2.1/bin/.ceph-wrapped"`

```shell
#!/nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/bin/python3.8
# -*- mode:python -*-
# vim: ts=4 sw=4 smarttab expandtab
#
# Processed in Makefile to add python #! line and version variable
#
#
```

It seems to me like we're maybe using the wrong Python, sometimes?
