From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide: fixup, remove skia from store
Date: Sat, 08 Oct 2022 19:47:31 +0000
Message-ID: <194982.c1272385958@nixpkgs.nixlore.dev>
In-Reply-To: <194982@nixpkgs.nixlore.dev>
References: <194982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194982#issuecomment-1272385958
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a look how skia is built. Skia adds the paths to its sources, which prevents Nix to remove the dependency.
Your solution works as expected. Putting skia source from nix store to the build directory removes the dependency to the store path.
I developed a second way to solve this issue, please have a look at https://github.com/NixOS/nixpkgs/pull/195123
