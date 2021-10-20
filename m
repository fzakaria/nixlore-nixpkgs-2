From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli2 build fails on nixpkgs-unstable on Darwin
Date: Wed, 20 Oct 2021 23:05:10 +0000
Message-ID: <136214.c948100740@nixpkgs.nixlore.dev>
In-Reply-To: <136214@nixpkgs.nixlore.dev>
References: <136214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136214#issuecomment-948100740
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vroad I don't think your output shows a build, just copying from the NixOS cache. AFAIK the problem is that the tests pass on Hydra but fail on some Macs. So if I update my channel before the build is cached on Hydra, my laptop tries to build it, which fails. If I wait enough time and try again once the build is cached on Hydra my system will update fine.

Tried today just to be sure and `nix-build -A awscli2` fails on 11dab9f5703cd34f1e5bd2e899f8f02cf549b22c.
