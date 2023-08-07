From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nixosSystem: Remove deprecated arguments, deprecate pkgs argument, and add errors to specialArgs
Date: Mon, 07 Aug 2023 07:18:22 +0000
Message-ID: <247448.rc1285471459@nixpkgs.nixlore.dev>
In-Reply-To: <247448.patch.f1bc019ecb0c@nixpkgs.nixlore.dev>
References: <247448@nixpkgs.nixlore.dev> <247448.patch.f1bc019ecb0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247448#discussion_r1285471459
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
> @@ -57,14 +53,12 @@ let
>          # they way through, but has the last priority behind everything else.
>          nixpkgs.system = lib.mkDefault system;
>        })
> -      ++
> -      (optional (pkgs_ != null) {
> -        _module.args.pkgs = lib.mkForce pkgs_;
> -      })

We shouldn't change the behavior with just a warning, and I feel like this is too big a change anyway - as this is the stable NixOS entrypoint.

How about we start with removing `pkgs` from `lib.nixosSystem`? That's a weird one, where it's unclear what the intent should even be: ignore `nixpkgs.*`? Use `readOnlyPkgs`? I think both are equally surprising and users should make a choice (if they pass `pkgs` at all).
