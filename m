From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.jupyter_server: fix build on aarch64-darwin
Date: Fri, 07 Oct 2022 10:30:42 +0000
Message-ID: <194832.rc989941843@nixpkgs.nixlore.dev>
In-Reply-To: <194832.patch.fc80a81cf5d4@nixpkgs.nixlore.dev>
References: <194832@nixpkgs.nixlore.dev> <194832.patch.fc80a81cf5d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194832#discussion_r989941843
X-GitHub-Login: SuperSandro2000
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

Do these fail for the same reason?
