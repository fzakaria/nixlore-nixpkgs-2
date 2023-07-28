From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Make condition clearer
Date: Fri, 28 Jul 2023 06:32:15 +0000
Message-ID: <245807.c1655108476@nixpkgs.nixlore.dev>
In-Reply-To: <245807@nixpkgs.nixlore.dev>
References: <245807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245807#issuecomment-1655108476
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~AFAICT we could just delete the conditional entirely.  The only way it could be true would be if the `postUnpack` changed `$sourceRoot` from a nonempty string to the empty string.  Otherwise we would've errored out already here, right?~

Edit: nevermind, I forgot about derivations that set `unpackPhase` to a string.
