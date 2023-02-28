From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `--target-host` to `nixos-generate-config` and `nixos-install`
Date: Tue, 28 Feb 2023 20:07:06 +0000
Message-ID: <217891.c1448810961@nixpkgs.nixlore.dev>
In-Reply-To: <217891@nixpkgs.nixlore.dev>
References: <217891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217891#issuecomment-1448810961
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that's `nixos-rebuild build` in (1)?

> Of course, that requires `nixos-install` on the target!

Ideally we shouldn't even need `nixos-rebuild` on the target. I think it only needs to copy the closure, set the profile and call activate. On the target, `nix` should suffice, even just a store-only one:
 - https://github.com/NixOS/rfcs/pull/134
 
Such minimalism is up to the final configuration though. It seems like a good tradeoff to keep some of these commands on the installation media configurations:

> * runs the local copy of `nixos-generate-config`
