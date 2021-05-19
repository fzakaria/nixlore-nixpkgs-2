From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: configuration-common.nix -> overrides.nix
Date: Wed, 19 May 2021 11:30:49 +0000
Message-ID: <123647.c844013827@nixpkgs.nixlore.dev>
In-Reply-To: <123647@nixpkgs.nixlore.dev>
References: <123647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123647#issuecomment-844013827
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> interesting feedback, do results outside configuration-common matter that much ?

We additional have:

* Platform-specific overrides: `configuration-arm.nix` (in the future probably `configuration-darwin.nix` as well)
* Compiler-specific overrides: `configuration-ghc*`
* Eternal overrides which make packages and nix behave well together: `configuration-nix.nix`
* Day-to-day fixes: `configuration-common.nix`

The latter is touched the most, but not the only important one of those, splitting them up does arguably make the whole affair more maintainable.
