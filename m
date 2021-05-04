From: "ydlr" <ydlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mix2nix: init at 0.1.2
Date: Tue, 04 May 2021 16:56:18 +0000
Message-ID: <121555.c832093354@nixpkgs.nixlore.dev>
In-Reply-To: <121555@nixpkgs.nixlore.dev>
References: <121555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121555#issuecomment-832093354
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am seeing similar errors with both cowboy_telemetry and telemetry_poller. In both cases, they are not able to find telemetry, even though telemetry builds fine and is symlinked into the build path for the dependent package.

Both packages use buildRebar3, which may be a starting point for finding the problem. 

fetch-mix-deps (and fetch-rebar-deps) is a clever and practical solution. Still, I'd to hate to give up on an approach that creates a separate derivation for each hex package because of build failures of a few (or even many) individual packages.
