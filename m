From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: Update Darwin bootstrap files
Date: Tue, 28 Mar 2023 12:30:41 +0000
Message-ID: <222717.c1486801889@nixpkgs.nixlore.dev>
In-Reply-To: <222717@nixpkgs.nixlore.dev>
References: <222717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222717#issuecomment-1486801889
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One reason to update bootstrap tools is it allows the x86_64-darwin stdenv to be bootstrapped with a newer SDK since that needs `pbxz` and the tbd tools. That was a blocker to moving forward with #180931, which replaced the override-based approach with a fully bootstrapped 11.0 stdenv on x86_64-darwin.

I’ve also started experimenting with exposing an `sdkPkgs` attribute that would allow you to use packages built against the newer SDK without having to stuff them into the `callPackage` workaround. That would also depend on newer bootstrap tools for the same reason.

Update: I should add that #180931 needs revised to break out the SDK changes into its own PR since many of the packages have been updated separately.
