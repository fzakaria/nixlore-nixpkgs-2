From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Mon, 22 May 2023 21:50:02 +0000
Message-ID: <222354.c1558068663@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-1558068663
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like with https://github.com/caddyserver/caddy/issues/5546 and https://github.com/caddyserver/caddy/issues/5548 fixed, the default behaviour as of the next Caddy release will be suboptimal (no caching) but not pathological, and it should be possible to port this logic a module to provide good ETags for Nix store content. Unfortunately I've never written a Caddy module before, so hopefully somebody else knows how to do that? It'd also be great to figure out if we can inject the module automatically so that people don't need to read the documentation and add custom configuration to have things Just Work.

If nobody else wants to look into doing this I might be able to at some point, although considering how long I let the previous PR rot I'd best not promise anything...
