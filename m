From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dockerTools.buildLayeredImage: Fix cross compilation
Date: Thu, 19 Nov 2020 14:47:55 +0000
Message-ID: <104271.r534492648@nixpkgs.nixlore.dev>
In-Reply-To: <104271@nixpkgs.nixlore.dev>
References: <104271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104271#pullrequestreview-534492648
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!
Let's make sure this doesn't break again by adding a test. Could you
 - add an example of cross compilation to `pkgs/build-support/docker/examples.nix`?
 - add a test case in `nixos/tests/docker-tools.nix`? Just `docker load`ing it is already useful. If that's not possible, just reference the example in a comment that explains why we can't easily load it yet.

You may be able to `run` the cross compiled image by loading it in a separate NixOS test that runs on the intended system type. Is that something you're comfortable with?
