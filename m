From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temporal-cli: Fix Darwin builds with sandbox enabled
Date: Tue, 11 Jul 2023 18:33:06 +0000
Message-ID: <242721.c1631305384@nixpkgs.nixlore.dev>
In-Reply-To: <242721@nixpkgs.nixlore.dev>
References: <242721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242721#issuecomment-1631305384
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tjni TIL about `__darwinAllowLocalNetworking`, thanks! Are there any downsides to that i.e. why is it not enabled by default?

Indeed, the `/etc/protocols` (and then hiding behind that will also be `/etc/services`) is occurring within a dependency; it’s possible to patch it but it’s quite cumbersome with the way the monolithic `buildGoModule` works.
