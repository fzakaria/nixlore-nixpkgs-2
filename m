From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "release.nix: add aarch64-darwin as a supportedSystem"
Date: Mon, 31 May 2021 14:07:18 +0000
Message-ID: <125076.c851515237@nixpkgs.nixlore.dev>
In-Reply-To: <125076@nixpkgs.nixlore.dev>
References: <125076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125076#issuecomment-851515237
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've looked into what broke the channel updates and it seems like ofborg doesn't build `tarball` job that's a channel blocker but rather comes with its own set of checks.

In order to have Hydra and ofborg agree, they both need to run the same checks. 

Historically Eelco was adding such checks to `tarball` job, so it would be best if we slit it up and then ofborg uses the same set of jobs as Hydra.

@grahamc did I get all facts straight?
