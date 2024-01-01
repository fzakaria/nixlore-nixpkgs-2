From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: watchman: huge closure with `boost.dev` dependence
Date: Mon, 01 Jan 2024 06:54:43 +0000
Message-ID: <248660.c1873190536@nixpkgs.nixlore.dev>
In-Reply-To: <248660@nixpkgs.nixlore.dev>
References: <248660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248660#issuecomment-1873190536
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome! I think the remaining issue is due to the `boost.dev` dependency (>100MiB), but this seems to be a long-standing problem: https://github.com/NixOS/nixpkgs/issues/45462. For watchman, the dependency chain is: `watchman -> folly -> boost.dev`:

```console
$ nix why-depends --all --precise nixpkgs\#watchman nixpkgs\#boost.dev
/nix/store/jsci9hsfbxiyvanr09y2jv1xmplxa6jd-watchman-2023.08.14.00
└───bin/watchman: …z63zs4-fmt-8.1.1/lib:/nix/store/bjmm3lshlbv99rx8mldnbb1yzhl2kya2-folly-2023.02.27.00/lib:/nix/st…
    → /nix/store/bjmm3lshlbv99rx8mldnbb1yzhl2kya2-folly-2023.02.27.00
    └───lib/cmake/folly/folly-targets.cmake: …INCLUDE_DIRECTORIES "/nix/store/h1r04r2cay50i5k96b3miw27v8r9zwkr-boost-1.81.0-dev/include;/nix/s…
        lib/pkgconfig/libfolly.pc: …DGFLAGS_IS_A_DLL=0 -I/nix/store/h1r04r2cay50i5k96b3miw27v8r9zwkr-boost-1.81.0-dev/include -I/nix…
        → /nix/store/h1r04r2cay50i5k96b3miw27v8r9zwkr-boost-1.81.0-dev
```

**Update:** ok, I think I figured it out: the dep `folly` should be a split package just like `boost`. We should probably add:

https://github.com/NixOS/nixpkgs/blob/006b6311606f608d86c4f740d9927b2924528912/pkgs/development/libraries/boost/generic.nix#L266-L267

I will try to do a PR when I am free.

**Update:** https://github.com/NixOS/nixpkgs/pull/278643 merged into `staging`, will be auto closed when it flows into `master`.
