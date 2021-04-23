From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.angr: don't override unicorn
Date: Fri, 23 Apr 2021 10:24:58 +0000
Message-ID: <120113.c825561676@nixpkgs.nixlore.dev>
In-Reply-To: <120113@nixpkgs.nixlore.dev>
References: <120113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120113#issuecomment-825561676
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We all agree that overriding is a last resort. Nobody wants it and everybody tries to avoid it but it helps to keep things functional. In a perfect world no pinning would be needed.

The requirement was relaxed but it was not enough. Thus, the overriding was introduced. The overriding of `unicorn` allows `angr` to work properly ( `1.0.2-rc4` is a release that is confirmed to work at the moment). I'm wondering how the ["Overriding Python packages"](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#overriding-python-packages) section fits in but from my point of view is the use case here a match.

I guess that `nix-shell` will detect a possible collisions if another `unicorn` release is pulled-in. Sure, there are other ways to get two different releases of a Python package into your environment like you could do in a classical `venv`.

> So is there any objection to merging this?

Removing the override breaks `angr` in a non-transparent way. This should be merged when the [fix](https://github.com/angr/angr/pull/2552) arrives.
