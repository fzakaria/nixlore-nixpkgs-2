From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: fix type of certificate options
Date: Mon, 21 Aug 2023 11:26:29 +0000
Message-ID: <250430.r1586780892@nixpkgs.nixlore.dev>
In-Reply-To: <250430@nixpkgs.nixlore.dev>
References: <250430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250430#pullrequestreview-1586780892
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

:-1: I disagree that `types.path` is the better option in cases where a path on a (remote) system is specified rather than a path used at build-time (e.g. `configFile = ./bashrc;`).

I see the following two use-cases for this:

* validating that a path is a path (can be done with `types.strMatching`)
* actually copying over a local path.

The second one is pretty problematic: it depends on the internal implementation whether or not this is turned into a store-path and copied to the deployed system (i.e. is `toString cfg.path` used or `${cfg.path}`) and if this changes in e.g. a refactoring of the module, this will break for everyone depending on one of these behaviors and is also extremely easy to miss, i.e. if this gets touched, I'm pretty sure that it won't show up in the release notes until someone gets bitten by it.

Also no offense @schra, but I don't think we should change code for a use-case we strictly recommend not to do, i.e. putting secrets into the store (that's for instance the reason why our networkd module only supports PrivatekeyFile and not PrivateKey for WireGuard). You should be able to work around this by manually creating a store-path with your secret, i.e. `builtins.toFile "fixme" (builtins.readFile ./sslcert)` until you've figured out a more suitable approach for you.
