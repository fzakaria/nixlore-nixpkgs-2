From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] graalvmXX-ee: remove; graalvmXX-ce: remove Ruby/Python/WASM support
Date: Sat, 16 Apr 2022 08:34:53 +0000
Message-ID: <168816.rc851603402@nixpkgs.nixlore.dev>
In-Reply-To: <168816.patch.bc73bc21ce93@nixpkgs.nixlore.dev>
References: <168816@nixpkgs.nixlore.dev> <168816.patch.bc73bc21ce93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168816#discussion_r851603402
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/default.nix b/pkgs/development/compilers/graalvm/community-edition/default.nix
> @@ -32,54 +30,52 @@ in
> [...]
> +        # TODO: error with native-image-installable-svm in aarch64-linux:
> +        # "Caused by: java.io.IOException: Cannot run program
> +        # "/nix/store/00000000000000000000000000000000-gcc-wrapper-9.3.0/bin/gcc" (in
> +        # directory"/tmp/SVM-0000000000000000000"): error=0, Failed to exec spawn
> +        # helper: pid: 19865, exit value: 1"
> +        products = [ "graalvm-ce" ];
> +        arch = "linux-aarch64";
> +      };

```suggestion
      aarch64-linux = {
        inherit products;
        arch = "linux-aarch64";
      };
```
