From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.nano: replace with script using GNU expect
Date: Tue, 01 Mar 2022 18:43:23 +0000
Message-ID: <161707.c1055744908@nixpkgs.nixlore.dev>
In-Reply-To: <161707@nixpkgs.nixlore.dev>
References: <161707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161707#issuecomment-1055744908
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the nixos:trunk-combined:tested job (or at least contributed to breaking it: #162317) at

https://github.com/NixOS/nixpkgs/blob/8725b29aa0ff69753d2daef5beb6abb454d29cfc/nixos/release-combined.nix#L101

18bd82edcc752d6a0e6cce1401ba0c81353a03ca removes that line. Since there doesn’t seem to be a way for Hydra aggregate jobs to refer to `passthru.tests` (due to the stripping performed by [`hydraJob`](https://github.com/NixOS/nixpkgs/blob/18bd82edcc752d6a0e6cce1401ba0c81353a03ca/lib/customisation.nix#L171)), we’ll need to keep this in mind when converting some tests to this style.
