From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.datatable: 0.10.1 -> 0.11.0, fix build
Date: Sun, 27 Sep 2020 15:18:35 +0000
Message-ID: <98688.rc495583304@nixpkgs.nixlore.dev>
In-Reply-To: <98688.patch.33f1c60829a8@nixpkgs.nixlore.dev>
References: <98688@nixpkgs.nixlore.dev> <98688.patch.33f1c60829a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98688#discussion_r495583304
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datatable/default.nix b/pkgs/development/python-modules/datatable/default.nix
> @@ -1,45 +1,59 @@
> [...]
> +      python_files = test_*.py test-*.py
> +    '';
> +  in ''
> +    # skip tests which are irrelevant to our installation or use way too much memory
> +    pytest -c ${pytestIni} \
> +      -k 'not (test_xfunction_paths or test_fread_from_cmd2 or test_cast_huge_to_str or test_create_large_string_column)' \
> +      tests/
>    '';

```suggestion
  pytestFlagsArray = let
    # ini file required to change python_files setting, not included in tarball
    pytestIni = writeText "pytest.ini" ''
      [pytest]
      python_files = test_*.py test-*.py
    '';
  in [
    "-c ${pytestIni}"
  ];
  disabledTests = [
    # skip tests which are irrelevant to our installation or use way too much memory
    "test_xfunction_paths"
    "test_fread_from_cmd2"
    "test_cast_huge_to_str"
    "test_create_large_string_column"
  ];
```
