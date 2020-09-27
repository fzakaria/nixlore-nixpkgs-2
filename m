From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.LaTeXML: use host perl and reenable tests except for epub
Date: Sun, 27 Sep 2020 18:24:21 +0000
Message-ID: <95812.c699670029@nixpkgs.nixlore.dev>
In-Reply-To: <95812@nixpkgs.nixlore.dev>
References: <95812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95812#issuecomment-699670029
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xworld21 The PR looks good to me, but we need to wait for e34c4f704c7 to reach `master` from `staging` before we can merge, or alternatively you could PR this against `staging` if you prefer.

Currently this PR fails against `perl-5.32.0` as it's missing `Pod::Find` provided by `perlPackages.PodParser`,  which is fixed in e34c4f704c7:

```
builder for '/nix/store/2kgqq6fajmrjr7yf8qjm10vf6k5cnv9n-perl5.32.0-LaTeXML-0.8.4.drv' failed with exit code 2; last 10 log lines:
  t/93_formats.t       (Wstat: 9216 Tests: 37 Failed: 36)
    Failed tests:  2-37
    Non-zero exit status: 36
  t/95_complex_config.t (Wstat: 768 Tests: 4 Failed: 3)
    Failed tests:  2-4
    Non-zero exit status: 3
  Files=29, Tests=375, 232 wallclock secs ( 0.29 usr  0.10 sys + 219.82 cusr 10.78 csys = 230.99 CPU)
  Result: FAIL
  Failed 6/29 test programs. 50/375 subtests failed.
  make: *** [Makefile:1760: test_dynamic] Error 255
cannot build derivation '/nix/store/52dic58h68vgahj8z8bd6953272snamn-env.drv': 1 dependencies couldn't be built
[1 built (1 failed), 56 copied (66.5 MiB), 10.7 MiB DL]
error: build of '/nix/store/52dic58h68vgahj8z8bd6953272snamn-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/95812
1 package failed to build:
perl532Packages.LaTeXML

1 package built:
perl530Packages.LaTeXML

```
