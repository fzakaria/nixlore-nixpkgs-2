From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] got: 0.83 -> 0.86
Date: Mon, 13 Mar 2023 06:25:17 +0000
Message-ID: <220891.c1465580340@nixpkgs.nixlore.dev>
In-Reply-To: <220891@nixpkgs.nixlore.dev>
References: <220891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220891#issuecomment-1465580340
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've applied the patch as you requested, @wahjava.
> 
> What are your thoughts on gating the darwin patch in [libbsd](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/libbsd/default.nix#L25) with `lib.optional stdenv.isDarwin`?

I don't have any strong opinions on that. AFAICT, if the functions in the question are already indicated as defined, then don't re-define them, which is fine.

In your commit you were marking those functions as being available (for GNU/Linux) when they weren't.
