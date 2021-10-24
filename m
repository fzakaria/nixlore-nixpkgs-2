From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python39Packages.pyautogui: init at 0.9.53
Date: Sun, 24 Oct 2021 00:54:03 +0000
Message-ID: <142698.rc735046397@nixpkgs.nixlore.dev>
In-Reply-To: <142698.patch.29990fb83db4@nixpkgs.nixlore.dev>
References: <142698@nixpkgs.nixlore.dev> <142698.patch.29990fb83db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142698#discussion_r735046397
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyautogui/default.nix b/pkgs/development/python-modules/pyautogui/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, buildPythonPackage
> +, fetchPypi
> +, isPyPy
> +, pkgs
> +}:
> +let
> +  inherit (lib) licenses maintainers;
> +in

It is very common to have `with lib` when defining the `meta` attribute, instead of globally inheriting in the derivation.
```nix
  meta = with lib; {
```
It is just a suggestion.
