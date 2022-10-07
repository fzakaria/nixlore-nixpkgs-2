From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.jupyter_server: fix build on aarch64-darwin
Date: Fri, 07 Oct 2022 10:50:15 +0000
Message-ID: <194832.rc989956251@nixpkgs.nixlore.dev>
In-Reply-To: <194832.rc989941843@nixpkgs.nixlore.dev>
References: <194832@nixpkgs.nixlore.dev> <194832.rc989941843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194832#discussion_r989956251
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter_server/default.nix b/pkgs/development/python-modules/jupyter_server/default.nix
> @@ -82,6 +82,9 @@ buildPythonPackage rec {
>    ];
>  
>    disabledTestPaths = [
> +    # nbconvert failed: `relax_add_props` kwargs of validate has been
> +    # deprecated for security reasons, and will be removed soon.
> +    "tests/nbconvert/test_handlers.py"
>      "tests/services/kernels/test_api.py"
>      "tests/services/sessions/test_api.py"

Nope. These exclusions are even unnecessary on my machine.
