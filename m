From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.typer: improve build reliability
Date: Sat, 21 Jan 2023 17:45:23 +0000
Message-ID: <207067.rc1083315769@nixpkgs.nixlore.dev>
In-Reply-To: <207067.patch.5738eafb4b4a@nixpkgs.nixlore.dev>
References: <207067@nixpkgs.nixlore.dev> <207067.patch.5738eafb4b4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207067#discussion_r1083315769
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typer/default.nix b/pkgs/development/python-modules/typer/default.nix
> @@ -53,12 +53,12 @@ buildPythonPackage rec {
>    preCheck = ''
>      export HOME=$(mktemp -d);
>    '';
> -  disabledTests = lib.optionals stdenv.isDarwin [
> +
> +  disabledTests = [
> +    "test_install_completion"

Tests should have a short comment why they are disabled.
