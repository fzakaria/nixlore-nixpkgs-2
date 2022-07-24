From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Sun, 24 Jul 2022 14:56:45 +0000
Message-ID: <181963.c1193334231@nixpkgs.nixlore.dev>
In-Reply-To: <181963@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#issuecomment-1193334231
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ble.sh is a frequently updated project. 

Not that frequently to be honest. Sometimes it does not receive a commit for 3 weeks which is totally fine.

> I don't think it's a good idea that I keep deciding which commit is valuable enough to update the nix package as a package maintainer.

We don't need to decide that. Whenever something more than a documentation change happens we just update it or when we feel like it. Packaging a two year old version and then requiring everyone to maintain their own overlay is just much more work for everyone.

> It's weird that the shell invoked by `nix develop` has `en_US.utf8`

Not really. ``nix develop`` build on top of your current shell which of course has a locales available. If you want to use them in the checkphase add ``glibcLocales`` to checkInputs and then add ``export LC_ALL=en_US.UTF-8`` to preCheck.
