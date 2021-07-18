From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: Only add `_file`-key if position of `args.modules` is actually know to the evaluator
Date: Sun, 18 Jul 2021 17:22:59 +0000
Message-ID: <130570.rc671872561@nixpkgs.nixlore.dev>
In-Reply-To: <130570.rc671872296@nixpkgs.nixlore.dev>
References: <130570@nixpkgs.nixlore.dev> <130570.rc671872296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130570#discussion_r671872561
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -49,12 +49,22 @@
> [...]
> +                    # Even though `modules` is a mandatory argument for `nixosSystem`, it doesn't
> +                    # mean that the evaluator keeps track of its position. If there are too many levels
> +                    # of indirection, the position gets lost at some point and `EvalState::mkPos`
> +                    # returns `null` in `libexpr`.
> +                    #
> +                    # Such an issue was found in https://github.com/NixOS/nixpkgs/commit/e14c24593420bb9057e7f38b40d17137eaeff9dd#commitcomment-53645936
> +                    # / https://github.com/divnix/digga/issues/87
> +                    intermediatePos = builtins.unsafeGetAttrPos "modules" args;

Sorry, I referenced one line too many here. My comment only applies to the inline comment

```suggestion
                    intermediatePos = builtins.unsafeGetAttrPos "modules" args;
```
