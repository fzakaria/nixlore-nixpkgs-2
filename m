From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spark: 3.2.2 -> 3.4.0
Date: Mon, 22 May 2023 18:17:01 +0000
Message-ID: <230737.c1557684671@nixpkgs.nixlore.dev>
In-Reply-To: <230737@nixpkgs.nixlore.dev>
References: <230737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230737#issuecomment-1557684671
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Dropping a package the moment a package has a CVE associated with it is not a practical security policy. I agree with adding `knownVulnerabilities`.

If this were a source-based package we might have tried to patch it, but there's a limit to what we can do with binary packages. I understand how hard it can be making source-based packages for java projects though.

Another motivation here was to drop older versions of packages before we unintentionally drag them into a new release, where we have to worry about them from a security perspective for another 6 months. For the vast majority of packages, we stick with one version of the package _unless_ it has multiple reverse dependencies in nixpkgs that require different versions. That not being the case, we went for the generic policy of removal here. If you want to stop this happening it might be useful to add a comment that the older versions *do* have users.

FWIW also, there's no actual rule stating that packages can't be _added_ to a stable branch after initial release, as long as it doesn't affect any existing packages. So it wouldn't have been the end of the world had this "missed" the deadline.
