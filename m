From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pywebview: 3.3.1 -> 3.4
Date: Mon, 05 Apr 2021 19:23:49 +0000
Message-ID: <115915.rc607280287@nixpkgs.nixlore.dev>
In-Reply-To: <115915.patch.1b154aacb169@nixpkgs.nixlore.dev>
References: <115915@nixpkgs.nixlore.dev> <115915.patch.1b154aacb169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115915#discussion_r607280287
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywebview/default.nix b/pkgs/development/python-modules/pywebview/default.nix
> @@ -1,25 +1,53 @@
> [...]
> +
>      pushd tests
> +    substituteInPlace run.sh \
> +      --replace "PYTHONPATH=.." "PYTHONPATH=$PYTHONPATH" \
> +      --replace "pywebviewtest test_js_api.py::test_concurrent ''${PYTEST_OPTIONS}" "# skip flaky test_js_api.py::test_concurrent"
> +
>      patchShebangs run.sh
> +    wrapQtApp run.sh

Is wrapping in $out done correct?
