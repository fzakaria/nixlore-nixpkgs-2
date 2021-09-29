From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: split python packages install more outputs than requested
Date: Wed, 29 Sep 2021 11:50:37 +0000
Message-ID: <139756.c930103432@nixpkgs.nixlore.dev>
In-Reply-To: <139756@nixpkgs.nixlore.dev>
References: <139756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139756#issuecomment-930103432
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the root cause seems to be that python calls extendDerivation on something that already had extendDerivation called on in. the first call introduces the attributes (by propagating from the builtin derivation) for every output and sets outputUnspecified. the second call propagates outputUnspecified to the individual outputs, which in turn causes buildEnv to install every output available even when asking for a specific output.

seeing how extendDerivation and buildEnv work together using outputUnspecified it seems like the proper fix would be to filter outputUnspecified from the attributes of specific outputs. we can open a PR for that, but would it be correct at all?
