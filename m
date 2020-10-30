From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdeApplications uses qt514 by default while all-packages.nix uses qt515, causing incompatibilites
Date: Fri, 30 Oct 2020 05:56:03 +0000
Message-ID: <100707.c719233158@nixpkgs.nixlore.dev>
In-Reply-To: <100707@nixpkgs.nixlore.dev>
References: <100707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100707#issuecomment-719233158
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about propagating the Qt version from the transitive dependencies vs those that have direct dependencies on Qt? This way anything that needs Qt either depends on it directly (and can depend on a specific version) or it will otherwise get the Qt of its dependenc(y|ies)?

You mean using passthrus? And what if you have say 3 deps from say kdeFrameworks, that each depends on qtbase, which dep's qtbase do you choose? Do you verify they all use the same qtbase?

I think because this can become a mess, we have `lib.newScope`. The problem is that we have slightly forgot about it, and we used different scopes' `callPackage`s all in all-packages.nix.

@FRidh is right in 2 points: 1) "always use the `callPackage` of the scope you are in", and 2) for that to be made clear, we need a `qt-applications.nix`.
