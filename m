From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Wed, 24 May 2023 22:52:24 +0000
Message-ID: <222354.c1562025807@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-1562025807
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/caddyserver/caddy/pull/5556#issuecomment-1562017286 points out that we *can* do this in a middleware handler, so I'll try getting that working. It still seems like we have a choice to make:

1. Use middleware, post-process `caddy adapt`: doesn't require patching Caddy at all, awkward with cross-compilation (especially with custom Caddy packages?), doesn't work on the command line
2. Use middleware, patch `routes.go` to inject our middleware whenever `file_server` is used: works everywhere, probably the easier-to-maintain patch, kind of gross
3. Just patch `staticfiles.go`: simple, works everywhere, requires more potential maintenance for patch breaks when updating Caddy

(btw I wish our module wrote out the JSON format directly; it doesn't make much sense to me for our structured configuration interface to output string templated Caddyfiles when those are designed for humans, but it'd be a compatibility break to fix that now...)
