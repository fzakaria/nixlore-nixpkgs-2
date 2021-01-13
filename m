From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-5.4.88-modules (aarch64) fails, blocking nixos-unstable
Date: Wed, 13 Jan 2021 12:07:38 +0000
Message-ID: <109252.c759406817@nixpkgs.nixlore.dev>
In-Reply-To: <109252@nixpkgs.nixlore.dev>
References: <109252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109252#issuecomment-759406817
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I guess it would be best to revert that commit in master for now and try to reland it via staging/staging-next as the [log](https://nix-cache.s3.amazonaws.com/log/09w1wqcclc75sfnfrj9xg68nrki26pyx-linux-5.4.88-modules-shrunk.drv) contains multiple modules that are "not found" (10 matches) and this might also affect other things (maybe additional builds/tests but it could also cause regressions outside of Nixpkgs as this changes the behaviour). But we could of course also try to fix the errors in master instead if someone prefers that.
