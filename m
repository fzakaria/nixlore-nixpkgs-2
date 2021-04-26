From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Mon, 26 Apr 2021 13:55:41 +0000
Message-ID: <119942.c826855571@nixpkgs.nixlore.dev>
In-Reply-To: <119942@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#issuecomment-826855571
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see how this can be useful in the case of using `overrideAttrs`, but i don't like that we would have to add this overhead to every package.

It is a common use case to use the current package in `passthru.tests`, so could we achieve this with a more elegant implementation? I don't have to manually specify something to be able to use `$out` in buildPhase, why do i have to for `passthru.tests`?

When thinking this further, what if i override a package and also test another package that depend on it in it's `passthru.tests`?
