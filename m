From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman: Add docker socket support
Date: Sat, 22 May 2021 06:36:18 +0000
Message-ID: <123841.c846362247@nixpkgs.nixlore.dev>
In-Reply-To: <123841@nixpkgs.nixlore.dev>
References: <123841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123841#issuecomment-846362247
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd lay it out as follows ...

This sound okay if the `networkSocket.server` `enum` option defaults to `null` so that `ghostunnel` needs to be explicitly selected, this would make it reasonably clear that it's a third party package/module and not podman itself.

I'll also ask that the test be split so that the core / first-party local socket be tested separately from the non-core / third party network socket. I'm fine with the local tests being added to the current core podman tests, we should also add a TODO for including docker compose test as part of the core tests as well.
