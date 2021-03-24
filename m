From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pure-maps: fix
Date: Wed, 24 Mar 2021 13:20:22 +0000
Message-ID: <117045.c805814168@nixpkgs.nixlore.dev>
In-Reply-To: <117045@nixpkgs.nixlore.dev>
References: <117045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117045#issuecomment-805814168
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can the first commit stand on its own, and if so, would you consider splitting this into two separate PRs? I'm not sure I agree with splitting out a vendored dependency just to essentially manually re-vendor it ourselves. By that I mean that:
* The added pythonPackages.geomag is not intended for general use: the developer maintains it solely as a dependency of pure-maps, and it would be rude of us to expect them to do any more than that (or to expose it in such a way that our users have such expectations)
* Since nothing else depends on it, and it's maintained by the same developer as pure-maps, it will effectively be tied to pure-maps and is extremely unlikely to be updated to any version other than what the latest version of pure-maps specifies. This means that most of the benefits of de-vendoring a dependency don't apply. For example, if there were a vulnerability discovered and fixed in geomag, pure-maps's vendored geomag will get the fix just as fast as our de-vendored version would.
* Essentially, the way I see it, geomag may be based on code developed elsewhere, but for all practical purposes it's now just part of the pure-maps codebase that happens to be stored as a git submodule.
