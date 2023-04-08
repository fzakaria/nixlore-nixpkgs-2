From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Various pypy3Packages fixes
Date: Sat, 08 Apr 2023 23:36:23 +0000
Message-ID: <225137.rc1161170325@nixpkgs.nixlore.dev>
In-Reply-To: <225137.patch.0e3b6c5634f3@nixpkgs.nixlore.dev>
References: <225137@nixpkgs.nixlore.dev> <225137.patch.0e3b6c5634f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225137#discussion_r1161170325
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/virtualenv/default.nix b/pkgs/development/python-modules/virtualenv/default.nix
> @@ -76,6 +75,10 @@ buildPythonPackage rec {
>      "test_seed_link_via_app_data"
>      # Permission Error
>      "test_bad_exe_py_info_no_raise"
> +  ] ++ lib.optionals (isPyPy) [
> +     "test_bash"
> +     "test_can_build_c_extensions"
> +     "test_discover_ok"

Those just don't work on pypy?
