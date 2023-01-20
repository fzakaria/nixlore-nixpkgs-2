From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fixes for overrideAttrs (split from #201734)
Date: Fri, 20 Jan 2023 11:36:31 +0000
Message-ID: <211685.rc1082395618@nixpkgs.nixlore.dev>
In-Reply-To: <211685.patch.b94fa2c25315@nixpkgs.nixlore.dev>
References: <211685@nixpkgs.nixlore.dev> <211685.patch.b94fa2c25315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211685#discussion_r1082395618
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -16,17 +16,22 @@ let
>    # This function introduces `overridePythonAttrs` and it overrides the call to `buildPythonPackage`.
>    makeOverridablePythonPackage = f: origArgs:
>      let
> -      ff = f origArgs;
> -      overrideWith = newArgs: origArgs // (if pkgs.lib.isFunction newArgs then newArgs origArgs else newArgs);
> +      args = lib.fix (lib.extends

By inlining `fix` and `extends`, and then simplifying the expression, you'll improve performance, but the gain will be marginal, as the performance stats indicate that this addition is in fact quite cheap. Readability is more important for now, as you're still working on this code.
