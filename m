From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyradiomics: init at 3.1.0
Date: Thu, 10 Jul 2025 18:21:34 +0000
Message-ID: <244537.rc2198401110@nixpkgs.nixlore.dev>
In-Reply-To: <244537.patch.237e4da744e9@nixpkgs.nixlore.dev>
References: <244537@nixpkgs.nixlore.dev> <244537.patch.237e4da744e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244537#discussion_r2198401110
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyradiomics/default.nix b/pkgs/development/python-modules/pyradiomics/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    "lung1_shape2D-original_shape2D"
> +    "lung2_shape2D-original_shape2D"
> +  ];
> +  # note the above elements of disabledTests are patterns, not exact tests,
> +  # so simply setting `disabledTests` does not suffice:
> +  pytestFlagsArray = [
> +    "-k '${toString (lib.intersperse "and" (lib.forEach disabledTests (t: "not ${t}")))}'"
> +  ];

Hi! I'm authoring a tree-wide change to deprecate `pytestFlagsArray` with `(enabled|disabled)(TestPaths|TestMarks|Tests)` and `pytestFlags`.

What does it mean by saying those elements are "patterns" instead of "exact tests"? The `pytestCheckHook` has been using `-k "not test1 or not test2"` to handle `disabledTests` even before the introduction of `pytestFlags`.
