From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Sat, 13 Mar 2021 09:58:41 +0000
Message-ID: <112477.c798066781@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-798066781
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I does make sense to me to call this new builder `releaseMix` or `buildMixRelease`. It may be out of scope, but @cw789 can you give more detail about what you would want for `buildMix`? If I recall correctly, there was some discussions about packaging individual Elixir libraries, but it seems the consensus was that it was not feasible.

@happysalada during my testing, I discovered that elixir releases doesn't read from the `runtime.exs` unless one was present during the build phase. My solution was to [create an empty one](https://github.com/minijackson/nixpkgs/blob/9f34df8ff5997adc6301f897b070ab2ea357a64f/pkgs/servers/mobilizon/default.nix#L34) in `preBuild`. If we want to favor using the elixir conf format for nixos modules, it might be nice to do it here automatically, but if we do not want to favor any configuration method by default, then feel free to skip this ^^
