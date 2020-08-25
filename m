From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unbreak haskellPackages.dhall-nix
Date: Tue, 25 Aug 2020 03:20:06 +0000
Message-ID: <96093.rc476109278@nixpkgs.nixlore.dev>
In-Reply-To: <96093.patch.0a7abe4625c1@nixpkgs.nixlore.dev>
References: <96093@nixpkgs.nixlore.dev> <96093.patch.0a7abe4625c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96093#discussion_r476109278
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -4415,7 +4415,6 @@ broken-packages:
>    - dhall-check
>    - dhall-docs
>    - dhall-fly
> -  - dhall-nix

Since you've removed this line, the next time the automatic Hackage updater script runs, it will mark `dhall-nix` as unbroken.

You shouldn't have to do anything on your end, as long as you've checked it does actually compile correctly when enabling building packages marked broken.
