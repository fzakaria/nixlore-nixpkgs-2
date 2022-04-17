From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mathematica: Support specifying a version via override
Date: Sun, 17 Apr 2022 10:00:09 +0000
Message-ID: <167383.c1100844549@nixpkgs.nixlore.dev>
In-Reply-To: <167383@nixpkgs.nixlore.dev>
References: <167383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167383#issuecomment-1100844549
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that end-users should not need to care about implementation details. In the meantime, I think brevity is also essential. Using `minorVersion` can be seen as a kind of internal design exposed to some degree. So if we are going to improve the interface, a simple `version` argument is all we need, just like many other packages.

A problem with Mathematica is that nobody probably has enough materials/energy to verify the build process across all versions: the old binaries are not easy to find, and downloading and installing even a single version takes a very long time. Taking this fact and that we evolve our build definitions along the way, we have multiple instances in the repository. The old definitions, e.g. `9.nix`, `10.nix` etc, are better kept untouched until someone with needs can test them.

So I think the change we need here is more like adding an intermediary redirecting layer: we keep an association of versions and their build definitions, and select the correct one to use upon the user's callings. The build definitions, either the current or the old ones, can be left as is.

I will be very glad to review the changes if you are willing to create one, or I can create a patch to see if it suits your needs.
