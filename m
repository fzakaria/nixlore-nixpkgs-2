From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openjdk[8, 11, 16]: add zulu javaFx on darwin
Date: Fri, 26 Nov 2021 12:04:18 +0000
Message-ID: <147275.rc757448480@nixpkgs.nixlore.dev>
In-Reply-To: <147275.patch.6893810bd85f@nixpkgs.nixlore.dev>
References: <147275@nixpkgs.nixlore.dev> <147275.patch.6893810bd85f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147275#discussion_r757448480
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/darwin/11.nix b/pkgs/development/compilers/openjdk/darwin/11.nix
> @@ -7,29 +13,35 @@ let
> [...]
> +      else "066whglrxx81c95grv2kxdbvyh32728ixhml2v44ildh549n4lhc";
>      };
>    }."${stdenv.hostPlatform.system}";
>  
>    jce-policies = fetchurl {
>      # Ugh, unversioned URLs... I hope this doesn't change often enough to cause pain before we move to a Darwin source build of OpenJDK!
> -    url    = "http://cdn.azul.com/zcek/bin/ZuluJCEPolicies.zip";
> +    url = "http://cdn.azul.com/zcek/bin/ZuluJCEPolicies.zip";

```suggestion
    url = "https://web.archive.org/web/20211126120343/http://cdn.azul.com/zcek/bin/ZuluJCEPolicies.zip";
```
We do not need to rely on hope.
