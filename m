From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coqPackages.mkCoqDerivation: add a lib.overrideCoqDerivation function
Date: Sat, 03 Sep 2022 14:48:45 +0000
Message-ID: <188766.rc962163867@nixpkgs.nixlore.dev>
In-Reply-To: <188766.patch.346454873ef2@nixpkgs.nixlore.dev>
References: <188766@nixpkgs.nixlore.dev> <188766.patch.346454873ef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188766#discussion_r962163867
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/coq/extra-lib.nix b/pkgs/build-support/coq/extra-lib.nix
> @@ -142,4 +142,41 @@ with builtins; with lib; recursiveUpdate lib (rec {
> [...]
> +     Note that there is a difference between using `.override` on a Coq
> +     library vs this `overrideCoqDerivation` function. `.override` allows you
> +     to modify arguments to the derivation itself, for instance by passing
> +     different versions of dependencies:
> +
> +     ```nix
> +     coqPackages.QuickCick.override { ssreflect = my-cool-ssreflect; }
> +     ```

It could be worth giving an example where `override` is used to change the `version` attribute so that readers do not get the wrong idea that they need to `overrideCoqDerivation` and change `defaultVersion` to use an already available version.
