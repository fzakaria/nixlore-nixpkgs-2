From: "dnaq" <dnaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb attribute should refer to a newer version
Date: Sat, 15 Jan 2022 19:13:49 +0000
Message-ID: <155121.c1013738714@nixpkgs.nixlore.dev>
In-Reply-To: <155121@nixpkgs.nixlore.dev>
References: <155121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155121#issuecomment-1013738714
X-GitHub-Login: dnaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's unfortunately not that easy due to mongo databases not being compatible between 3.x and 4.2, and 4.2 is the only nixpkgs derivation that uses the new version of scons.

We might need to keep the old version of pyyaml laying around and do some stateVersion trickery in the nixos modules that use mongo to not break people's installations.

I could make a pull request for pyyaml to automatically select the old version if built with python2, that would be enough for the current version of mongodb to work.
