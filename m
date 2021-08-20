From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flitter: init at unstable-2020-10-05
Date: Fri, 20 Aug 2021 13:17:38 +0000
Message-ID: <122562.rc692938502@nixpkgs.nixlore.dev>
In-Reply-To: <122562.rc692189430@nixpkgs.nixlore.dev>
References: <122562@nixpkgs.nixlore.dev> <122562.rc692189430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122562#discussion_r692938502
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flitter/default.nix b/pkgs/tools/misc/flitter/default.nix
> @@ -0,0 +1,53 @@
> +{ lib
> +, ocamlPackages
> +, fetchFromGitHub
> +, makeWrapper
> +, python3
> +}:
> +
> +ocamlPackages.buildDunePackage rec {

Is there a reason to add `flitter` to `all-packages` instead of `ocaml-modules`? Is it because it's not a library? I see some packages (`hol_light` is an example) that are defined in `ocaml-packages` and then inherited in `all-packages`, but I'm not sure if there is a policy for this or if one of the patterns is more common.
