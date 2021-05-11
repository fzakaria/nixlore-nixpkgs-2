From: "ydlr" <ydlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Tue, 11 May 2021 02:53:28 +0000
Message-ID: <122374.c837690148@nixpkgs.nixlore.dev>
In-Reply-To: <122374@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#issuecomment-837690148
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, so after giving it some thought, here is what I understand from the build-mix file.
> The variable ERL_LIBS is used to define all the dependencies (this is legacy from rebar3). This variable doesn't have any other use that saying that all the dependencies are there.
> This is read inside the mix-bootstrap escript to make all the symlinks.
> Rather than going from nix to escript to nix (which seems a little convoluted), why don't we directly, inside the configure step make the symlinks?

ERL_LIBS are used to find dependencies in runtime. The symlinks are only used when building. They do not end up in the final derivation.

Relevant documentation on ERL_LIBS: http://erlang.org/doc/man/code.html#code-path
