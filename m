From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dart: 2.18.4 -> 2.19.3, refactor, and add tests
Date: Thu, 16 Mar 2023 10:41:14 +0000
Message-ID: <219875.rc1138451392@nixpkgs.nixlore.dev>
In-Reply-To: <219875.patch.d8164446a474@nixpkgs.nixlore.dev>
References: <219875@nixpkgs.nixlore.dev> <219875.patch.d8164446a474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219875#discussion_r1138451392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/default.nix b/pkgs/development/compilers/dart/default.nix
> @@ -56,9 +58,27 @@ stdenv.mkDerivation {
> [...]
> +      dart create --no-pub $PROJECTNAME
> +
> +      [[ -d $PROJECTNAME ]]
> +      [[ -f $PROJECTNAME/bin/$PROJECTNAME.dart ]]
> +      touch $out
> +    '';
>  
> +    testCompile = runCommand "dart-test-compile" { nativeBuildInputs = [ finalAttrs.finalPackage ] ++ lib.optionals stdenv.isDarwin [ darwin.cctools darwin.sigtool ]; } ''

```suggestion
    testCompile = runCommand "dart-test-compile" {
      nativeBuildInputs = [ finalAttrs.finalPackage ]
        ++ lib.optionals stdenv.isDarwin [ darwin.cctools darwin.sigtool ];
    } ''
```
