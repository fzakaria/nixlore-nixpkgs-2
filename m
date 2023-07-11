From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temporal-cli: Fix Darwin builds with sandbox enabled
Date: Tue, 11 Jul 2023 18:47:35 +0000
Message-ID: <242721.c1631341314@nixpkgs.nixlore.dev>
In-Reply-To: <242721@nixpkgs.nixlore.dev>
References: <242721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242721#issuecomment-1631341314
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> TIL about `__darwinAllowLocalNetworking`, thanks! Are there any downsides to that i.e. why is it not enabled by default?

We can see [from the code](https://github.com/NixOS/nix/blob/4a880c3cc085841a1537040405bc142fefffd7ff/src/libstore/build/sandbox-defaults.sb#L44) that it also enables access to some other things as well, but I don't know why it isn't enabled by default :)

> Indeed, the `/etc/protocols` (and then hiding behind that will also be `/etc/services`) is occurring within a dependency; it’s possible to patch it but it’s quite cumbersome with the way the monolithic `buildGoModule` works.

Yes, I don't know how to move past this yet aside from disabling the test (and I don't even know how to do that properly in buildGoModule).
