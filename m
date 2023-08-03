From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: 2.6.4 -> 2.7.2
Date: Thu, 03 Aug 2023 11:07:29 +0000
Message-ID: <246859.c1663787454@nixpkgs.nixlore.dev>
In-Reply-To: <246859@nixpkgs.nixlore.dev>
References: <246859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246859#issuecomment-1663787454
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The VM test fails because Caddy no longer emits an `etag` for files with unix time `0` or `1`, specifically implemented for nix environments.

See https://github.com/caddyserver/caddy/pull/5550, https://github.com/caddyserver/caddy/pull/5547 and https://github.com/NixOS/nixpkgs/pull/222354

I'd argue in favor of removing our `etag` subtest for now, and I'll try (no promises though) to reimplement it, including a test for the new `etag` override, some time in the future.
