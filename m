From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmd 2.095.1 -> 2.096.1
Date: Thu, 10 Jun 2021 11:48:15 +0000
Message-ID: <124758.c858552915@nixpkgs.nixlore.dev>
In-Reply-To: <124758@nixpkgs.nixlore.dev>
References: <124758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124758#issuecomment-858552915
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I have to change that `Foundation` thing back. I'm getting an error: `error: anonymous function at pkgs/development/compilers/dmd/default.nix:1:1 called with unexpected argument 'Foundation', at /nix/store/cw66211ys33h76zixb0p76hb0vladllc-unstable-21.11pre294109.fbfb79400a0/unstable/lib/customisation.nix:69:16`.

This error persist even if I try to specify the Foundation argument when building:
```
nix-build -E "let pkgs = import <unstable> {}; in pkgs.callPackage ./default.nix {version = \"2.097.0\"; Foundation = pkgs.darwin.apple_sdk.frameworks.Foundation;}"
```
I do not have enough experience about Nix to figure this one out.

EDIT: realised it's because the arguments are not passed to `sourcebuild.nix` without explicit inheriting in `default.nix`. I need to redesign this thing. Closing for now.
