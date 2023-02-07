From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zig 0.10.1: SIGILL on SSE4a instruction insertq
Date: Tue, 07 Feb 2023 19:46:21 +0000
Message-ID: <214356.c1421350194@nixpkgs.nixlore.dev>
In-Reply-To: <214356@nixpkgs.nixlore.dev>
References: <214356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214356#issuecomment-1421350194
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did talk to @ifreund over River's IRC room and he did say this:
>guessing that the real problem there is nix not setting -DZIG_TARGET_MCPU=baseline when building zig

I presume this would be a different from the approach given in https://github.com/NixOS/nixpkgs/pull/214440?
If my understanding is correct, that PR attempts to solve it by passing `-mcpu` to `zig build-exe` while this would make it so that the Zig binary itself is less platform-dependent?
