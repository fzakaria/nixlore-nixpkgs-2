From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: fix succeedOnFailure
Date: Tue, 19 Dec 2023 22:05:07 +0000
Message-ID: <200917.rc1431981861@nixpkgs.nixlore.dev>
In-Reply-To: <200917.patch.51518a5fd34c@nixpkgs.nixlore.dev>
References: <200917@nixpkgs.nixlore.dev> <200917.patch.51518a5fd34c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200917#discussion_r1431981861
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -175,6 +175,11 @@ let
>        # without running any commands. Because this will also skip `shopt -s extglob`
>        # commands and extglob affects the Bash parser, we enable extglob always.
>        shellDryRun = "${stdenv.shell} -n -O extglob";
> +
> +      tests = {
> +        succeedOnFailure = import ../tests/succeedOnFailure.nix { inherit stdenv; };
> +      };
> +      passthru.tests = lib.warn "Use `stdenv.tests` instead. `passthru` is a `mkDerivation` detail." stdenv.tests;

Should this be triggered by ``nix eval``? I have encountered this on my system and other peoples and I am unsure if the issue is here or in nix eval.
