From: "fiksn" <fiksn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: cherry-pick fix for CVE-2023-4911 "Looney Tunables"
Date: Tue, 03 Oct 2023 22:56:39 +0000
Message-ID: <258856.c1745852710@nixpkgs.nixlore.dev>
In-Reply-To: <258856@nixpkgs.nixlore.dev>
References: <258856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258856#issuecomment-1745852710
X-GitHub-Login: fiksn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until this gets merged I am running an overlay like this on my machine:
```
self: super:
let fetchpatch = (import super.path { }).fetchpatch; in
{
  glibc = super.glibc.overrideAttrs (old: rec {
    patches = old.patches ++ [
      (fetchpatch {
        name = "CVE-2023-4911.patch";
        url = "https://sourceware.org/git/?p=glibc.git;a=commitdiff_plain;h=1056e5b4c3f2d90ed2b4a55f96add28da2f4c8fa;hp=0d5f9ea97f1b39f2a855756078771673a68497e1";
        hash = "sha256-3J55jF0I7AUHyh8QAFCDcBCpfymmnlgrlMcSM1/dM6I=";
        excludes = [ "*tst-env-setuid-tunables.c*" ];
      })
    ];
  });
}
```
this should be equivalent or am I missing something?
