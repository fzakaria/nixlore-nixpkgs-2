From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pytest-helpers-namespace: add missing dependency
Date: Fri, 30 Apr 2021 02:00:54 +0000
Message-ID: <121122.rc623535158@nixpkgs.nixlore.dev>
In-Reply-To: <121122.rc623486760@nixpkgs.nixlore.dev>
References: <121122@nixpkgs.nixlore.dev> <121122.rc623486760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121122#discussion_r623535158
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypiserver/default.nix b/pkgs/development/python-modules/pypiserver/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    export HOME=$TMPDIR
> +  '';
> +
> +  checkInputs = [ passlib pytestCheckHook twine webtest ];
> +
> +  # These tests try to use the network
> +  disabledTests =
> +    [ "test_pipInstall_openOk" "test_pipInstall_authedOk" "test_hash_algos" ];

Also network related. It tries something with twine and what not.
