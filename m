From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add forSystems
Date: Fri, 06 May 2022 22:29:48 +0000
Message-ID: <171864.r965231793@nixpkgs.nixlore.dev>
In-Reply-To: <171864@nixpkgs.nixlore.dev>
References: <171864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171864#pullrequestreview-965231793
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As mentioned on [Matrix](https://matrix.to/#/!kjdutkOsheZdjqYmqp:nixos.org/$CyEdkuBk_RLcfyE1Tjv-T8u0kzQO0jOkHcTFTD-B7uE?via=nixos.org&via=matrix.org&via=nixos.dev), I do not think it add value either.

In your examples, you can just use `nixpkgs.legacyPackages` directly. And I would say most of the time, you will actually want to pass extra arguments to `nixpkgs`, and in that case you would be instantiating Nixpkgs twice (first in [`legacyPackages`](https://github.com/NixOS/nixpkgs/blob/f0bb39d4b7d0feacda4a763b85947c3caf73c6df/flake.nix#L43) just to get `path`, and then in your function).

Also see https://github.com/NixOS/nixpkgs/pull/123117, https://github.com/NixOS/nixpkgs/pull/124866, https://github.com/NixOS/nixpkgs/pull/155709, https://github.com/NixOS/nixpkgs/pull/171235. We probably want to stabilize an API first.
