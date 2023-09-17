From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper.extractCmd: fix use in cross compilation
Date: Sun, 17 Sep 2023 02:16:15 +0000
Message-ID: <255188.rc1328032332@nixpkgs.nixlore.dev>
In-Reply-To: <255188.patch.c6e11d15ce14@nixpkgs.nixlore.dev>
References: <255188@nixpkgs.nixlore.dev> <255188.patch.c6e11d15ce14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255188#discussion_r1328032332
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper/default.nix b/pkgs/build-support/setup-hooks/make-binary-wrapper/default.nix
> @@ -19,7 +19,7 @@ makeSetupHook {
>    passthru = {
>      # Extract the function call used to create a binary wrapper from its embedded docstring
>      extractCmd = writeShellScript "extract-binary-wrapper-cmd" ''
> -      strings -dw "$1" | sed -n '/^makeCWrapper/,/^$/ p'
> +      ${cc.targetPrefix}strings -dw "$1" | sed -n '/^makeCWrapper/,/^$/ p'

```suggestion
      ${cc.bintools.targetPrefix}strings -dw "$1" | sed -n '/^makeCWrapper/,/^$/ p'
```
strings is from bintools
