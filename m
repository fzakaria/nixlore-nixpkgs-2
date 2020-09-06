From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.copySystemConfiguration + flake = ThrownError
Date: Sun, 06 Sep 2020 06:54:26 +0000
Message-ID: <97252.c687712070@nixpkgs.nixlore.dev>
In-Reply-To: <97252@nixpkgs.nixlore.dev>
References: <97252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97252#issuecomment-687712070
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because `NIX_PATH` is impure (env vars in general, really), and thus flakes disallows it by default (as you can see in the error message).

I don't think there's any pure (i.e. flakes-supporting) way to make this work -- or, at least, I can't think of any.

What sort of functionality would you expect out of this? With flakes, I think it'd be hard to distill people's arbitrarily-complex configurations into a single configuration.nix to place at /run/current-system/configuration.nix...
