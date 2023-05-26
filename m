From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 1.33.3 -> 1.34.0
Date: Fri, 26 May 2023 09:15:38 +0000
Message-ID: <233989.rc1206476960@nixpkgs.nixlore.dev>
In-Reply-To: <233989.patch.bf12e00bac0a@nixpkgs.nixlore.dev>
References: <233989@nixpkgs.nixlore.dev> <233989.patch.bf12e00bac0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233989#discussion_r1206476960
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/deno/default.nix b/pkgs/development/web/deno/default.nix
> @@ -12,26 +13,27 @@
> [...]
>    buildInputs = lib.optionals stdenv.isDarwin (
>      [ libiconv darwin.libobjc ] ++
> -    (with darwin.apple_sdk.frameworks; [ Security CoreServices Metal Foundation QuartzCore ])
> +    (
> +      with darwin.apple_sdk.frameworks;
> +      [ Security CoreServices Metal Foundation QuartzCore ] ++
> +      # for lld
> +      lib.optionals (stdenv.isAarch64) [ CoreFoundation ]

Doesn't change the error:

```
ld64.lld: error: cannot open /nix/store/dnyxqchjna2y3lrwxnmg16nv6f992c3p-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/CoreFoundation: No such file or directory
          clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```
