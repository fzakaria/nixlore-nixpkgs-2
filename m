From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Fri, 30 Jun 2023 21:23:07 +0000
Message-ID: <240433.rc1248294507@nixpkgs.nixlore.dev>
In-Reply-To: <240433.rc1248124796@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev> <240433.rc1248124796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#discussion_r1248294507
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -314,495 +368,1016 @@ rec {
> [...]
> +      libxml2 = super.libxml2.override { pythonSupport = false; };
> +
> +      ninja = super.ninja.override { buildDocs = false; };
> +
> +      python3 = super.python3Minimal;
> +
> +      darwin = super.darwin.overrideScope (selfDarwin: superDarwin: {
> +        inherit (prevStage.darwin) system_cmds;

`prevStage` is the package set produced by the previous stage in the bootstrap. It is used when the bootstrap needs to propagate a package from a previous stage.

`superDarwin` refers to the darwin scope before the `overrideScope` is applied. Its packages are from the current stage. It is usually used to modify a package for rebuild.
