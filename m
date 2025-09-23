From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: PCP (Performance Co-Pilot)
Date: Tue, 23 Sep 2025 22:30:55 +0000
Message-ID: <179676.c3325752608@nixpkgs.nixlore.dev>
In-Reply-To: <179676@nixpkgs.nixlore.dev>
References: <179676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179676#issuecomment-3325752608
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I put up two PR's. One to [drop the existing `pcp` package][1] and one that depends on it, to [add `pcp` with version 7.0.1][2].

There will need to be some discussion on how to proceed (if at all) with the name reuse, I still don't know what the policy is and haven't received any reply from that package maintainer both on GitHub and Matrix unfortunately.

> If you need help, I can try to give you support 💪

Feel free to make PRs to my [pcp][3] or [pcp-module][4] branch! Especially the latter, PCP has a lot of configuration and ground to cover, and also it would be nice to run the PCP QA suite as NixOS VM tests.

And [as mentioned in the `pcp` PR][2], I am considering putting all the PMDAs into its own package set like `pcpPackages.pmda` or something similar, so that they can be installed separately. If you have any suggestions on how to organize it then I'd love to hear them as well. Perhaps if I add a `pcpPackages` set and make the main package `pcpPackages.pcp`, then the top-level name does not need to be reused at all.

[1]: https://github.com/NixOS/nixpkgs/pull/445646
[2]: https://github.com/NixOS/nixpkgs/pull/445654
[3]: https://github.com/andre4ik3/nixpkgs/tree/pcp
[4]: https://github.com/andre4ik3/nixpkgs/tree/pcp-module
