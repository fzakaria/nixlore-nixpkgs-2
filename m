From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python310Packages.jupyterlab: 3.6.3 -> 4.0.3
Date: Fri, 06 Oct 2023 18:18:22 +0000
Message-ID: <244209.rc1349173898@nixpkgs.nixlore.dev>
In-Reply-To: <244209.patch.1f820d2c571e@nixpkgs.nixlore.dev>
References: <244209@nixpkgs.nixlore.dev> <244209.patch.1f820d2c571e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244209#discussion_r1349173898
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-server/default.nix b/pkgs/development/python-modules/jupyter-server/default.nix
> @@ -85,11 +89,16 @@ buildPythonPackage rec {
> [...]
>      # attempts to use trashcan, build env doesn't allow this
>      "test_delete"
>      # test is presumable broken in sandbox
>      "test_authorized_requests"
> +    # Insufficient access privileges for operation
> +    "test_regression_is_hidden"
> +  ] ++ lib.optionals (stdenv.isLinux && stdenv.isAarch64) [
> +    "test_copy_big_dir"

This now seems to fail on x86_64-linux, too

Fix in #259428
