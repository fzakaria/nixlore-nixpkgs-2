From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.NetAsyncWebSocket: init at 0.13
Date: Thu, 29 Oct 2020 17:55:29 +0000
Message-ID: <102071.c718921980@nixpkgs.nixlore.dev>
In-Reply-To: <102071@nixpkgs.nixlore.dev>
References: <102071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102071#issuecomment-718921980
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 102071` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 2 packages failed to build:

Thanks for this, though not sure how to resolve as I don't have a Mac here :thinking: since its `IO::Socket::INET` that complained, it may have to be further up beyond the `IO::Async::Stream`.

I can probably add `doCheck = !stdenv.isDarwin;` since the failure only really come from testing (e.g. to apply a test `IO::Socket::INET` handle in https://metacpan.org/source/PEVANS/Net-Async-WebSocket-0.13/t/02server.t#L20-23)

(Can also disable network testing completely, esp. on sandbox)
