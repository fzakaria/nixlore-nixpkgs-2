From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zeroconf: disable tests on darwin
Date: Mon, 07 Nov 2022 01:28:08 +0000
Message-ID: <199518.c1304971496@nixpkgs.nixlore.dev>
In-Reply-To: <199518@nixpkgs.nixlore.dev>
References: <199518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199518#issuecomment-1304971496
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a race condition honestly, and if it affects aarch64-darwin it very likely also affects x86_64-darwin the same. I restarted the build on hydra and it completed this time. If we disable the tests, let's do it on both darwins.
