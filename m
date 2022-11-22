From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] subsurface: 5.0.2 -> 5.0.10
Date: Tue, 22 Nov 2022 11:02:50 +0000
Message-ID: <202145.c1323494453@nixpkgs.nixlore.dev>
In-Reply-To: <202145@nixpkgs.nixlore.dev>
References: <202145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202145#issuecomment-1323494453
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the version detection in https://github.com/subsurface/subsurface/blob/b5889f0f3c614ffbeae36e05eddc4b4466c27ac6/cmake/Modules/version.cmake and https://github.com/subsurface/subsurface/blob/b5889f0f3c614ffbeae36e05eddc4b4466c27ac6/scripts/get-version doesn't quite work with the nix build process.
Any chance you could hardcode that one in cmake instaed? Otherwise the app says it's running a development version at startup and:
```
/results/subsurface/bin/subsurface --version
Subsurface v,
```
