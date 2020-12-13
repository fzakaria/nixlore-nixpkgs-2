From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/adapters.nix: add isStatic when static stdenv adapter is used
Date: Sun, 13 Dec 2020 17:03:13 +0000
Message-ID: <97047.c744037036@nixpkgs.nixlore.dev>
In-Reply-To: <97047@nixpkgs.nixlore.dev>
References: <97047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97047#issuecomment-744037036
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I had to repeat the nix derivation in for static builds in https://github.com/NixOS/nix/blob/92438c70d2291a02577e02b9462f53c23817aebd/flake.nix#L442-L477 because the overlay would try to override the new nix derivation I was putting in. I take this as evidence that having an overlay is the wrong approach. Note that switching `self`s to `super`s would cure this exact problem, have cause the opposite problem where you override for some reason but *do* still want the static changes.
