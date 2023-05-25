From: "mholt" <mholt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Thu, 25 May 2023 18:24:15 +0000
Message-ID: <222354.c1563326639@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-1563326639
X-GitHub-Login: mholt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That plugin looks pretty good to me. The primary overhead is 1 extra function on the call stack, which should be negligible.

One thing to note, I believe the Go standard library calls `IsAbs()` for you in `Abs()`! So you don't have to do it yourself.

I'll be reviewing relevant PR(s) momentarily.
