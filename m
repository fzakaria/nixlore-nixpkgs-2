From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] vulkan-sdk: 1.3.254 -> 1.3.257
Date: Fri, 21 Jul 2023 23:36:22 +0000
Message-ID: <243780.r1541931536@nixpkgs.nixlore.dev>
In-Reply-To: <243780@nixpkgs.nixlore.dev>
References: <243780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243780#pullrequestreview-1541931536
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think we should not publish releases that are not tagged SDK versions. As discussed in e.g. https://github.com/NixOS/nixpkgs/pull/243780#discussion_r1270747593, these intermediate versions do not necessarily exist at all for some necessary components of the SDK, and we should not ascribe version numbers to packages which do not exist upstream, nor ever update stable releases to untagged, unstable releases. 

If we must(?) publish versions of downstream packages that rely on bleeding-edge Vulkan versions, then those downstream packages can easily override the vulkan-headers derivation. There should be no need to override any other components, which means less work for everybody besides.

We might also encourage upstream maintainers to not require unstable versions of Vulkan. This PR's motivating requirement seems to be coming from a handwritten check in a build system (https://github.com/NixOS/nixpkgs/pull/243304#discussion_r1263070945); it's not clear if the package in question actually needs a bleeding-edge Vulkan header at all. Most Vulkan updates are irrelevant to the overwhelming majority of applications.
