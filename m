From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Tue, 09 Mar 2021 16:07:00 +0000
Message-ID: <112477.r607442457@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#pullrequestreview-607442457
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some more experimenting with packaging Mobilizon with this PR, and I've found other sources of impurity. One is the beam bytecode (although it might be the non-reproducible deps that I'm temporarily using), and the other one is the [COOKIE](https://erlang.org/doc/reference_manual/distributed.html#security) file in the release, which seems to be randomly generated.

I think it is safe to remove this file from the output, since it can be overridden from environment variables, so we can set these from NixOS modules, command-line, etc.

Edit: I think it is also better not to store the cookie world-readable in the nix store, for security reasons
