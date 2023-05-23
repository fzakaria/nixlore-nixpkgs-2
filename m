From: "mholt" <mholt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Tue, 23 May 2023 16:07:17 +0000
Message-ID: <222354.c1559744800@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-1559744800
X-GitHub-Login: mholt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@charles-dyfis-net

> Would you accept a patch to staticfiles having it add details about which file a request resolved to to request context?

Sure, but instead of adding a new value to the context, it might make more sense / be more useful as a var. One line of code should do it:

https://github.com/caddyserver/caddy/blob/cee4441cb1d485b38d728168a315cda5641d84fb/modules/caddyhttp/vars.go#L316

(Pass in the request context)
