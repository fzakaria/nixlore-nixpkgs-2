From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.trustme: Fix tests on aarch64
Date: Tue, 29 Nov 2022 14:12:40 +0000
Message-ID: <203584.r1197621511@nixpkgs.nixlore.dev>
In-Reply-To: <203584@nixpkgs.nixlore.dev>
References: <203584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203584#pullrequestreview-1197621511
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Old version was broken on Linux Aarch64 because it failed the `!stdenv.isAarch64` part of the check.

New version fails on x86_64 Darwin because it fails the `!stdenv.isDarwin` check, but it would pass the `!stdenv.isAarch64` part.

We want to OR, not AND.
