From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost171: remove
Date: Sun, 26 Sep 2021 16:58:08 +0000
Message-ID: <134930.c927336788@nixpkgs.nixlore.dev>
In-Reply-To: <134930@nixpkgs.nixlore.dev>
References: <134930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134930#issuecomment-927336788
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mikepurvis If it is just about boost you could of course just pull in this particular derivation from an earlier NixOS release like so:
```nix
let
  boost171 = callPackage (import <nixos-21.05/pkgs/development/libraries/boost/1.71.nix>) {
    inherit (buildPackages) boost-build;
  };
in
# ...
```
This calls the old boost with the current nixpkgs dependencies ( I have not tested it ). I initially removed this because no other application was using it. So, it is hard to know what library is being used outside of nixpkgs unless some application within nixpkgs is using it. Maybe we need some guidelines for this in the future.
