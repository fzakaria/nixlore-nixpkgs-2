From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Thu, 31 Dec 2020 22:39:40 +0000
Message-ID: <105877.rc550701301@nixpkgs.nixlore.dev>
In-Reply-To: <105877.patch.90b7ca268557@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev> <105877.patch.90b7ca268557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#discussion_r550701301
X-GitHub-Login: vbgl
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

Is the `meta.coqFilter` attribute undocumented on purpose? I.e., not to be used by the casual contributor (contrary to `compatibleCoqVersions`).
