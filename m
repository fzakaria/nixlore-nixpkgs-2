From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.config.allowUnfreePredicate does not work with flakes
Date: Mon, 22 Apr 2024 05:56:02 +0000
Message-ID: <118115.c2068547933@nixpkgs.nixlore.dev>
In-Reply-To: <118115@nixpkgs.nixlore.dev>
References: <118115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118115#issuecomment-2068547933
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has been 3 years since I opened this issue. I suspect that the problem is caused by direct specification of the `pkgs` argument when calling `lib.nixosSystem`, for I cannot reproduce it without specifying the `pkgs` there. Thank you all for helping out!

Now I think `pkgs`-wide overriding should be done inside `configuration.nix` instead of the `pkgs` argument of `lib.nixosSystem` wherever possible.

The "cached failure" of flake when doing flake-based `nixos-rebuild` still bites, but that's out of the scope of this issue.

> I think we might want to add a warning in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/nixpkgs.nix if both nixpkgs.pkgs and nixpkgs.config are set, to make it clear that the latter is ignored. cc @roberth

Should we close it now, or should we document such shadowing behavior? (Not sure where `nixpkgs.lib.nixosSystem` is documented.)
