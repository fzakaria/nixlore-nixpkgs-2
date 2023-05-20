From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Sat, 20 May 2023 12:47:17 +0000
Message-ID: <222354.c1555904527@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-1555904527
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI -- upstream Caddy appears to be aiming a change (caddyserver/caddy#5547) at v2.7.0 that will leave any ETag set by a prior handler unmodified when it reaches the static-file serving code. (I have my own packaging for Caddy that pulls in some plugins, and so had missed the upstream work going on here in writing that PR).

I could see pulling `calculateNixStoreEtag` out of the code here into a handler exposed as a plugin. The disadvantage of that is that it requires the configuration to actually engage any such handler, but the advantage is that it gets folks out of needing to maintain a patch.
