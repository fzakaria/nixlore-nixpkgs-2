From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdeApplications uses qt514 by default while all-packages.nix uses qt515, causing incompatibilites
Date: Fri, 30 Oct 2020 12:53:18 +0000
Message-ID: <100707.c719534725@nixpkgs.nixlore.dev>
In-Reply-To: <100707@nixpkgs.nixlore.dev>
References: <100707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100707#issuecomment-719534725
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt packaging is in a way similar to Python packaging. With Python it is important that all packages involved use the same versions of common dependencies. With Qt it is important that an application or your environment (e.g. plasma with its widgets) has dependencies that are all working with the same Qt version. Hence the reason we have a versioned `libsForQt`. This works fine, however, it breaks as soon as libraries are called from outside that set. This used to be the case with Python until about 4~5 years ago and is why I am strict regarding how we call Python packages.

The work mainly done now by @doronbehar is to put the libraries back in the correct scope and call applications with the correct scope in `all-packages.nix`. In principle that is sufficient, however, for clarity it may be wiser to put both applications and libraries in a `qt-packages.nix`. 

Whether we should separate applications from libraries I don't know. With Python that is done because applications may override transitive dependencies, whereas with the libraries that would lead to inconsistencies. With Qt, it typically does not happen that we need to consider other versions of dependencies aside from Qt versions, so I don't think there is a need to do so. There is however the practical part to consider regarding `recurseIntoAttrs`; do we actually want to recurse into the set for all versions, especially when applications are in there as well?

As @doronbehar quoted me, I think we should avoid this `myscope.callPackage` pattern in `all-packages.nix`, and thus preferably have Qt-based applications also somewhere else, whether that is in a `qt-packages.nix` or `qt-applications.nix`, I leave open for now.
