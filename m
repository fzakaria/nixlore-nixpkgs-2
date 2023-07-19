From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.tensorflow-datasets: 4.8.2 -> 4.9.2
Date: Wed, 19 Jul 2023 06:37:44 +0000
Message-ID: <243010.rc1267603117@nixpkgs.nixlore.dev>
In-Reply-To: <243010.rc1266053149@nixpkgs.nixlore.dev>
References: <243010@nixpkgs.nixlore.dev> <243010.rc1266053149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243010#discussion_r1267603117
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mwtypes/default.nix b/pkgs/development/python-modules/mwtypes/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  nativeCheckInputs = [ nose ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    nosetests \
> +      -e "test_normalize_path_bad_extension" \
> +      -e "test_open_file"

Ok ! I didn't know that.
I tested and indeed it works. I switched to
```nix
nativeCheckInputs = [ pytestCheckHooks ];

checkInputs = [ nose ];

disabledTests = [
  ...
];
```
for all of those packages and it seems to work fine.

Also, I adopted the following convention stated in the nixpkgs manual:
_Arguments should be listed in the order they are used, with the exception of lib, which always goes first._
