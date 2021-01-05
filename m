From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Tue, 05 Jan 2021 00:06:56 +0000
Message-ID: <105877.rc551642036@nixpkgs.nixlore.dev>
In-Reply-To: <105877.rc550701301@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev> <105877.rc550701301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#discussion_r551642036
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -64,23 +70,22 @@ let
> [...]
> -        let p = v.compatibleCoqVersions or (_: true); in
> -        lib.optional (p coq.coq-version)
> -          (lib.nameValuePair name (
> -            if lib.isAttrs v && v.recurseForDerivations or false
> -            then filterCoqPackages coq v
> -            else v))
> +      lib.concatMap (name: let v = set.${name} or null; in
> +          lib.optional (! v.meta.coqFilter or false)

The way to declare a package incompatible and withdraw it from `coqPackages` is tp set `defaultVersion` to `null`.
