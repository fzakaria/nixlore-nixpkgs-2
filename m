From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hickle: 4.0.4 -> 5.0.2; unbreak
Date: Sun, 04 Sep 2022 17:29:58 +0000
Message-ID: <189209.rc962345878@nixpkgs.nixlore.dev>
In-Reply-To: <189209.rc962198798@nixpkgs.nixlore.dev>
References: <189209@nixpkgs.nixlore.dev> <189209.rc962198798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189209#discussion_r962345878
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywick/default.nix b/pkgs/development/python-modules/pywick/default.nix
> @@ -28,18 +31,13 @@ buildPythonPackage rec {
> [...]
> -    runHook preCheck
> -    pytest tests/
> -    runHook postCheck
> -  '';
> +  checkInputs = [ pytestCheckHook ];
>  
>    meta = {
> +    broken = true;  # requires albumentations (stalled PR: https://github.com/NixOS/nixpkgs/pull/165715)

I've moved meta.broken to last.

I tried to cherry-pick from the other PR but it looks like there's also a transitive dependency on `python3Packages.imgaug` which is broken right now until it adds `scikitimage` 0.19 compatibility.
