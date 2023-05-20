From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pympler: fix tests
Date: Sat, 20 May 2023 17:35:35 +0000
Message-ID: <233038.rc1199639071@nixpkgs.nixlore.dev>
In-Reply-To: <233038.patch.f07f108c7c0f@nixpkgs.nixlore.dev>
References: <233038@nixpkgs.nixlore.dev> <233038.patch.f07f108c7c0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233038#discussion_r1199639071
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pympler/default.nix b/pkgs/development/python-modules/pympler/default.nix
> @@ -13,14 +16,37 @@ buildPythonPackage rec {
> [...]
>      pytestCheckHook
>    ];
>  
> +  # There is a version of bottle bundled with Pympler, but it is broken on
> +  # Python 3.11. Fortunately, Pympler will preferentially import an external
> +  # bottle if it is available, so we make it an explicit dependency on later
> +  # Pythons.
> +  propagatedBuildInputs = lib.optionals (pythonAtLeast "3.11") [

Suggest doing this non-conditionally - I think in general we'd prefer it to be using our own version of `bottle` if possible.
