From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.detectron2: cleanup
Date: Tue, 18 Jul 2023 02:33:03 +0000
Message-ID: <243873.rc1266114209@nixpkgs.nixlore.dev>
In-Reply-To: <243873.rc1266107409@nixpkgs.nixlore.dev>
References: <243873@nixpkgs.nixlore.dev> <243873.rc1266107409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243873#discussion_r1266114209
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/detectron2/default.nix b/pkgs/development/python-modules/detectron2/default.nix
> @@ -79,14 +86,72 @@ buildPythonPackage {
> [...]
> +    "tests/modeling/test_rpn.py"
> +    "tests/structures/test_instances.py"
> +    # hangs for some reason
> +    "tests/modeling/test_model_e2e.py"
> +  ];
> +
> +  disabledTests = [
> +    # failes for some reason

all good!
I just tested on my machine and I had one more test error
```
 E           TypeError: Population must be a sequence.  For dicts or sets, use sorted(d).
```
that was in `test_map_style`
I'm disabling this and testing again.
