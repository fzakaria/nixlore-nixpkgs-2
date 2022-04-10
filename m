From: "xeals" <xeals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk18: init at 18+37
Date: Sun, 10 Apr 2022 04:00:53 +0000
Message-ID: <165354.rc846708893@nixpkgs.nixlore.dev>
In-Reply-To: <165354.rc846097288@nixpkgs.nixlore.dev>
References: <165354@nixpkgs.nixlore.dev> <165354.rc846097288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165354#discussion_r846708893
X-GitHub-Login: xeals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/18.nix b/pkgs/development/compilers/openjdk/18.nix
> @@ -0,0 +1,167 @@
> [...]
> +  openjdk = stdenv.mkDerivation {
> +    pname = "openjdk" + lib.optionalString headless "-headless";
> +    version = "${version.feature}+${version.build}";
> +
> +    src = fetchFromGitHub {
> +      owner = "openjdk";
> +      repo = "jdk${version.feature}u";
> +      rev = "jdk-${version.feature}+${version.build}";

`version` here refers to the attrset above, not the usual `derivation.version` attribute:

```nix
let
  version = {
    feature = "18";
    build = "36";
  };
  ...
```

I can rename and/or inline those variables (also used in derivation version, src repo, and a configure flag) but I'm following convention of other `openjdk` derivations.
