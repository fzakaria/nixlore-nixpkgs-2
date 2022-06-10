From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.myst-parser: init at 0.18.0
Date: Fri, 10 Jun 2022 08:39:28 +0000
Message-ID: <177029.rc894295008@nixpkgs.nixlore.dev>
In-Reply-To: <177029.patch.7da38d0f4a2b@nixpkgs.nixlore.dev>
References: <177029@nixpkgs.nixlore.dev> <177029.patch.7da38d0f4a2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177029#discussion_r894295008
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/myst-parser/default.nix b/pkgs/development/python-modules/myst-parser/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    sphinx
> +    typing-extensions
> +  ];
> +
> +  pythonImportsCheck = [ "myst_parser" ];
> +
> +  # Tests are actually failing
> +  doCheck = false;

Most tests are working:

```bash
[...]
FAILED tests/test_sphinx/test_sphinx_builds.py::test_footnotes - AssertionErr...
FAILED tests/test_sphinx/test_sphinx_builds.py::test_gettext_html - Assertion...
FAILED tests/test_sphinx/test_sphinx_builds.py::test_fieldlist_extension - As...
=========== 4 failed, 997 passed, 12 skipped, 18 warnings in 16.60s ============
```

Exclude the failing ones.

```nix
  disabledTests = [
    # AssertionError due to different files
    "test_basic"
    "test_footnotes"
    "test_gettext_html"
    "test_fieldlist_extension"
  ];
```
