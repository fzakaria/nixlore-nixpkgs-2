From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] sphinx: 5.3.0 -> 7.0.1
Date: Fri, 25 Aug 2023 20:36:01 +0000
Message-ID: <244625.rc1306128528@nixpkgs.nixlore.dev>
In-Reply-To: <244625.patch.fb4a272a2a6f@nixpkgs.nixlore.dev>
References: <244625@nixpkgs.nixlore.dev> <244625.patch.fb4a272a2a6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244625#discussion_r1306128528
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
> @@ -84,67 +84,20 @@ buildPythonPackage rec {
> [...]
> -    "test_auth_header_no_match"
> -    "test_follows_redirects_on_GET"
> -    "test_connect_to_selfsigned_fails"
> -  ] ++ lib.optionals isPyPy [
> +  disabledTests = lib.optionals isPyPy [
>      # PyPy has not __builtins__ which get asserted
>      # https://doc.pypy.org/en/latest/cpython_differences.html#miscellaneous
>      "test_autosummary_generate_content_for_module"

Can you update the meta of https://github.com/NixOS/nixpkgs/pull/249230/files#diff-0502dd4cb83cdba6f252045e2ffd96d11d10e86fd251ec96664f10ba7c9f0146R163 here?
