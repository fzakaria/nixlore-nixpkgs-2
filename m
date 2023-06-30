From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr_2: fix CVE-2021-3933, enable tests
Date: Fri, 30 Jun 2023 10:18:00 +0000
Message-ID: <234754.c1614448419@nixpkgs.nixlore.dev>
In-Reply-To: <234754@nixpkgs.nixlore.dev>
References: <234754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234754#issuecomment-1614448419
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais :
> _I suspect the difference is that, in your example, OfBorg has been told to build openexr, so once it gets to that point, that's the only thing that machine is building. Whereas in my example, it's building other things at the same time, so there'll be more load over all. That matches my experience on my personal machine too, where every build of dependent packages I've done recently has failed due to openexr, but when I build it on its own, the problem goes away, and I can then finish the rest of my build with no probelm._

Here's an attempt to fix the problem by splitting the OpenEXR.IlmImf test into smaller parts: https://github.com/NixOS/nixpkgs/pull/240660.

Alternatively, we could simply disable the openexr_2 tests again, the same way they were disabled before this PR.
