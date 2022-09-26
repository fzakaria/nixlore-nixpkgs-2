From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frawk: init at 0.4.6
Date: Mon, 26 Sep 2022 21:09:36 +0000
Message-ID: <192964.rc980507144@nixpkgs.nixlore.dev>
In-Reply-To: <192964.rc980500755@nixpkgs.nixlore.dev>
References: <192964@nixpkgs.nixlore.dev> <192964.rc980500755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192964#discussion_r980507144
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/frawk/default.nix b/pkgs/tools/text/frawk/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  buildInputs = [ libxml2 ncurses zlib ];
> +
> +  buildNoDefaultFeatures = true;
> +  buildFeatures = features;
> +
> +  preBuild = lib.optionalString (elem "default" features || elem "llvm_backend" features) ''
> +    export LLVM_SYS_120_PREFIX=${llvmPackages_12.llvm.dev}
> +  '' + lib.optionalString (elem "default" features || elem "unstable" features) ''

any reason why `lib.elem` is preferred here? there seems to be more `builtins.elem` then `lib.elem` currently in nixpkgs

```console
$ rg -F "lib.elem " | wc -l
51

$ rg -F "builtins.elem " | wc -l
94
```
