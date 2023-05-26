From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Fri, 26 May 2023 11:41:27 +0000
Message-ID: <222354.c1564263455@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-1564263455
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This might interact weirdly with load balancing or other multiple-machine setups: two servers serving the exact same file are likely to give different ETags due to differing inode numbers. This could impair caching and I can imagine this being a blocker for Caddy doing this upstream. (The converse - a collision between two identical inodes with different content for the same URL across multiple servers - seems unlikely in any realistic setup.)

caddy is already using mtime in etag, which the same reasoning applies.
