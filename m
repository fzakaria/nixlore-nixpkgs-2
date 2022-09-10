From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.shapely: 1.8.2 -> 1.8.4
Date: Sat, 10 Sep 2022 12:00:35 +0000
Message-ID: <190157.rc967641228@nixpkgs.nixlore.dev>
In-Reply-To: <190157.patch.2b6c72e17306@nixpkgs.nixlore.dev>
References: <190157@nixpkgs.nixlore.dev> <190157.patch.2b6c72e17306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190157#discussion_r967641228
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shapely/default.nix b/pkgs/development/python-modules/shapely/default.nix
> @@ -58,6 +52,12 @@ buildPythonPackage rec {
> [...]
>    disabledTests = [
>      "test_collection"
> +
> +    # FIXME(lf-): these logging tests are broken, which is definitely our
> +    # fault. I've tried figuring out the cause and failed.
> +    "test_error_handler_exception"
> +    "test_error_handler"
> +    "test_info_handler"

Do you have the sandbox enabled on darwin? Because these tests pass fine for me on linux and darwin with the sandbox disabled.
