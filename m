From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Wed, 05 Apr 2023 12:57:02 +0000
Message-ID: <218870.c1497442192@nixpkgs.nixlore.dev>
In-Reply-To: <218870@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#issuecomment-1497442192
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Maybe it is a good question if we want to set hydraPlatforms to [] outside a known-used set
>
>Sounds good, I can take this task. I'll create a patch that sets an empty `hydraPlatforms` based on an allow-list of packages, starting from what was available in `lispPackages`

Thanks

>Should we also remove `recurseIntoAttrs` from `lispPackages` and `lispPackages_new`, now that `sbclPackages` is the preferred option?

Indeed!

>I also noticed that `clasp-common-lisp` won't build on arm. How to disable it, so that it runs only on x86_64 ?

Hmm. https://github.com/clasp-developers/clasp/blob/main/src/core/corePackage.cc#L1294 says no upstream support, so just set the platforms, I think.

>> could I invite you to create a NixOS team @NixOS/lisp
>
>Sounds good, created the org and added @lukego @7c6f434c (Hope that's fine with you). 

Fine with me. Maybe also @hraban ? Anyone else interested?
