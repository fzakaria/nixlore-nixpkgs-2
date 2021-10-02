From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Frozen haskellPackages set for 21.05 to ease backporting bug fix releases
Date: Sat, 02 Oct 2021 13:52:15 +0000
Message-ID: <138407.rc720682373@nixpkgs.nixlore.dev>
In-Reply-To: <138407.rc717591183@nixpkgs.nixlore.dev>
References: <138407@nixpkgs.nixlore.dev> <138407.rc717591183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138407#discussion_r720682373
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1593,7 +1585,7 @@ self: super: {
>  
>    # 2020-12-05: http-client is fixed on too old version
>    essence-of-live-coding-warp = doJailbreak (super.essence-of-live-coding-warp.override {
> -    http-client = self.http-client_0_7_8;
> +    http-client = self.http-client_0_7_9;

This change does not consider the versioned attributes part of the stable interface of the release branch. This is fair I think: They are mostly not well tested (most probably don't compile) and intended for internal use. If you need a certain version of a package, it is always better to use `callHackage`.

The upgrades done in the change are mostly to fix eval errors, alternatively, I could've added an `extra-packages` directive. However, I don't want to inflate `hackage-packages.nix` unnecessarily and we are allowed to do non-breaking (as per PVP) package updates.

Since this would need to go through a staging cycle anyways, we also have the opportunity to catch edge cases and regressions from this.

Preserving all versioned attributes is unfeasible: This would mean that we'd have to retain a versioned attribute for every version of the package released during the lifetime of the release branch in order to never remove an attribute someone *may* be using.
