From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pywebview: 3.3.1 -> 3.4
Date: Thu, 11 Mar 2021 11:47:09 +0000
Message-ID: <115915.rc592294119@nixpkgs.nixlore.dev>
In-Reply-To: <115915.patch.1b154aacb169@nixpkgs.nixlore.dev>
References: <115915@nixpkgs.nixlore.dev> <115915.patch.1b154aacb169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115915#discussion_r592294119
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywebview/default.nix b/pkgs/development/python-modules/pywebview/default.nix
> @@ -1,25 +1,54 @@
> [...]
> +    # QStandardPaths: XDG_RUNTIME_DIR not set
> +    export XDG_RUNTIME_DIR=$HOME/xdg-runtime-dir
> +
>      pushd tests
> +    substituteInPlace run.sh --replace "PYTHONPATH=.." "PYTHONPATH=$PYTHONPATH"
> +
> +    # test seems flaky
> +    sed -i '/test_js_api.py::test_concurrent/d' run.sh

Can we use substituteInPlace here?
