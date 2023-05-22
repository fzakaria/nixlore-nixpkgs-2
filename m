From: "mholt" <mholt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Mon, 22 May 2023 22:34:10 +0000
Message-ID: <222354.c1558123022@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-1558123022
X-GitHub-Login: mholt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a pretty good tutorial (according to feedback I've received) for writing Caddy plugins: https://caddyserver.com/docs/extending-caddy

However, plugins will typically need to be explicitly configured to be used/enabled. This is by design to help prevent surprises.

I think the optimal solution, after seeing how the Go standard lib doesn't set the Last-Modified header if the timestamp is 0, is for Nix to emit 0 instead of 1. I think the alternate solution of petitioning the Go project to also not set Last-Modified if the mod time is 1 might be a tricky sell because it might be too arbitrary or too unusual of a use case, especially since "Nix should just emit 0 instead of 1" (I'm predicting their counterargument).

The next solution after that might be a Caddy patch so that no config is needed. However this would involve your team maintaining a (very lightweight) fork. Not a ton of work IMO but probably not super fun.

Worst case: users add a line of config:

```
header -Last-Modified
```

to at least delete the header with wrong information.

Let me know if I/we can help at all!
