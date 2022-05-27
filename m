From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.uvicorn: 0.17.5 -> 0.17.6
Date: Fri, 27 May 2022 17:25:02 +0000
Message-ID: <174783.c1139830701@nixpkgs.nixlore.dev>
In-Reply-To: <174783@nixpkgs.nixlore.dev>
References: <174783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174783#issuecomment-1139830701
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Graham and I briefly discussed one possible way to address this: a `home-assistant-component-tests` derivation, with each individual test available in the `passthru` of that derivation. This way ofborg will think of `home-assistant-component-tests` as a single derivation, but the individual component tests may still be built by utilizing the `passthru` functionality.

That would make nixpkgs-review not build those packages anymore.



> 2\. If they should not individually count as part of the rebuild count, then they should not be discoverable in a way that ofborg will try to count them.

I think we need some meta (?) attribute telling e.g. ofborg that a package is only a test. Would also help with https://github.com/repology/repology-rules/issues/591.
