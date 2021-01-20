From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add function argument order convention
Date: Wed, 20 Jan 2021 03:51:41 +0000
Message-ID: <110060.c763311093@nixpkgs.nixlore.dev>
In-Reply-To: <110060@nixpkgs.nixlore.dev>
References: <110060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110060#issuecomment-763311093
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ffmpeg is definitely the exception, not the norm. I'm more accustomed to seeing fairly straightforward examples that would likely stand up to this kind of treatment. Presumably you've had a similar experience.

What I'd like to see is the whole `callPackage` convention being replaced with a structured package format, with configuration à la Gentoo's USE flags. It's a shame that the proposed [config DSL](https://www.youtube.com/watch?v=8M6yvJC00J4&t=22m07s) hasn't yet appeared, as I feel it would really help with some of these problems. A structured config format could have these comments instead be docstrings, as you said, allowing them to be queried — again, as on Gentoo:


```
v@gentoo ~> equery u coreutils
[ Legend : U - final flag setting for installation]
[        : I - package is installed with flag     ]
[ Colors : set, unset                             ]
 * Found these USE flags for sys-apps/coreutils-8.32-r1:
 U I
 + + acl       : Add support for Access Control Lists
 + + caps      : Add Linux capabilities support in output of file utilities (ls, dir, ...) via sys-libs/libcap
 - - gmp       : Add support for dev-libs/gmp (GNU MP library)
 - - hostname  : Build the hostname program
 - - kill      : Build the kill program
 - - multicall : Build all tools into a single `coreutils` program akin to busybox to save space
 + + nls       : Add Native Language Support (using gettext - GNU locale utilities)
 - - static    : !!do not set this during bootstrap!! Causes binaries to be statically linked instead of dynamically
 - - test      : Enable dependencies and/or preparations necessary to run tests (usually controlled by FEATURES=test but can be toggled independently)
 - - vanilla   : Do not add extra patches which change default behaviour; DO NOT USE THIS ON A GLOBAL SCALE as the severity of the meaning changes drastically
```
