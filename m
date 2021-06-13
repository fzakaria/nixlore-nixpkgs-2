From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkit: 0.118 -> 0.119
Date: Sun, 13 Jun 2021 19:05:12 +0000
Message-ID: <126688.c860256062@nixpkgs.nixlore.dev>
In-Reply-To: <126688@nixpkgs.nixlore.dev>
References: <126688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126688#issuecomment-860256062
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now, I have done a couple of things.

* Reconfigured this PR for merging into `staging` due to the large rebuilds caused from the change
* Updated the license configuration to `lgpl2Only`
* Added the `preCheck` and `postCheck` hooks for the `check` phase

For `mocklibc`, I have a couple of concerns related to creating a package for it.

* I believe `polkit` vendors a copy of `mocklibc` due to the fact that the original project seems to be unmaintained since 2011
    * https://code.google.com/archive/p/mocklibc/source/default/commits
    * https://code.google.com/archive/p/mocklibc/issues
        * PolicyKit team submitted a patch in 2015 that never got integrated: https://bugs.freedesktop.org/show_bug.cgi?id=87716
    * Vendored changed made to `mocklibc` in the `polkit` repository: 
      https://gitlab.freedesktop.org/polkit/polkit/-/commits/master/test/mocklibc
* We could provide two versions for a `mocklibc` package, a default and a polkit version
    * The polkit version would use the `mocklibc` source from the `polkit` release tarballs
    * The default version would pull from the Google Code Archive
    * The problem I see is versioning in this model
        * When pulling from `polkit`, I would expect the versioning to match that of the `polkit` version (e.g. `0.118`, `0.119`, `0.120`, etc)
        * However when using the default version from Google Code Archive, the versions won't match up (which adds confusion)

I think the proper flow for introducing `meson` build for the `polkit` package would be first to have a separate PR for introducing `mocklibc` as a standalone package _or_  to use the vendored copy of `mocklibc` in the `polkit` releases.
