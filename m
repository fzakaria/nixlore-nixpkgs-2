From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [openssl] remove run-time dependency of perl due to c_rehash
Date: Fri, 10 Mar 2023 13:39:58 +0000
Message-ID: <219323.rc1132390121@nixpkgs.nixlore.dev>
In-Reply-To: <219323.patch.e05a85956696@nixpkgs.nixlore.dev>
References: <219323@nixpkgs.nixlore.dev> <219323.patch.e05a85956696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219323#discussion_r1132390121
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -184,6 +191,13 @@ let
> [...]
>        substituteInPlace $out/bin/c_rehash --replace ${buildPackages.perl}/bin/perl "/usr/bin/env perl"
> +    '' + lib.optionalString (!withPerl)
> +    # Replace perl based c_rehash script with c_rehash_shim
> +    ''
> +      substitute \
> +        ${c_rehash_shim} \
> +        $out/bin/c_rehash \
> +        --replace /usr/bin/openssl "${placeholder "bin"}/bin/openssl"

```suggestion
    '' + lib.optionalString (!withPerl) ''
      makeWrapper $bin/bin/openssl $bin/bin/c_rehash \
        --add-flags "rehash"
```
and move to after $bin is created
