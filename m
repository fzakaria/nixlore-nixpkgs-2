From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsx86Darwin: init
Date: Sun, 16 Oct 2022 23:58:33 +0000
Message-ID: <161657.c1280098936@nixpkgs.nixlore.dev>
In-Reply-To: <161657@nixpkgs.nixlore.dev>
References: <161657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161657#issuecomment-1280098936
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why don't we generate such a set for all of our systems combinations?

I think in general it's very simple to override the system of the package set, so there's no need for a specific set, unless there's more complex changes to be done to make it work, or a particular reason for it to exist.

Actually now thinking about that particular reason, we could call it `pkgsRosettaIntel`: it makes it clear that it's there to support usage under rosetta, it lets us use `Intel` as the Apple terminology for binary kinds as it related to rosetta is `Intel` for x86_64 and `Apple` for `aarch64`, and it lets us configure more specific overrides that would apply to rosetta without making it confusing for users that wouldn't expect something called `pkgsx86_64Darwin` to relate to rosetta.
