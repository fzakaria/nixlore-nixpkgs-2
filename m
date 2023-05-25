From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Thu, 25 May 2023 21:53:17 +0000
Message-ID: <222354.c1563548840@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-1563548840
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I imagine the overhead is probably mostly just retrieving the information from the context rather than the actual additional handler, and I'm guessing even that probably comes out in the wash. `filepath.Abs` does check for absolute paths, but then it calls `filepath.Clean` on the result, which we don't need and which I believe turned out to be expensive enough to reliably measure in requests/sec benchmarks :(

Do you have any thoughts on the `routes.go` patch in https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-1562020769? It's not the most elegant thing in the world, for sure, but I'm wondering if there's a better way we can make sure users get a good experience with `caddy file-server` etc. out of the box other than carrying a patch for that or `staticfiles.go`.
