From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperscan: add checkPhase
Date: Thu, 31 Aug 2023 19:19:43 +0000
Message-ID: <252509.rc1312118719@nixpkgs.nixlore.dev>
In-Reply-To: <252509.patch.1fb1d7bc2650@nixpkgs.nixlore.dev>
References: <252509@nixpkgs.nixlore.dev> <252509.patch.1fb1d7bc2650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252509#discussion_r1312118719
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hyperscan/default.nix b/pkgs/development/libraries/hyperscan/default.nix
> @@ -41,6 +41,11 @@ stdenv.mkDerivation (finalAttrs: {
>        --replace "includedir=@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_INCLUDEDIR@" "includedir=@CMAKE_INSTALL_INCLUDEDIR@"
>    '';
>  
> +  doCheck = true;
> +  checkPhase = ''
> +    bin/unit-hyperscan
> +  '';

```suggestion
  checkPhase = ''
    runHook preCheck

    bin/unit-hyperscan

    runHook postCheck
  '';
```
