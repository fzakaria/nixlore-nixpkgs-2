From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.black: disable test on aarch64-linux
Date: Sun, 05 Jun 2022 16:22:17 +0000
Message-ID: <176410.rc889709617@nixpkgs.nixlore.dev>
In-Reply-To: <176410.patch.3fcf9f18ddfd@nixpkgs.nixlore.dev>
References: <176410@nixpkgs.nixlore.dev> <176410.patch.3fcf9f18ddfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176410#discussion_r889709617
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
> @@ -60,6 +60,9 @@ buildPythonPackage rec {
>      # Fail on Hydra, see https://github.com/NixOS/nixpkgs/pull/130785
>      "test_bpo_2142_workaround"
>      "test_skip_magic_trailing_comma"
> +  ] ++ lib.optionals (stdenv.isLinux and stdenv.isAarch64) [

```suggestion
  ] ++ lib.optionals (stdenv.isLinux && stdenv.isAarch64) [
```
