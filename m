From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Flutter: 3.0.4 -> 3.3.3, flutter.dart: 2.17.5 -> 2.18.2, add a flutter2 package for "legacy" dependents
Date: Fri, 07 Oct 2022 20:44:55 +0000
Message-ID: <189338.rc990487161@nixpkgs.nixlore.dev>
In-Reply-To: <189338.patch.4a74e239b5fd@nixpkgs.nixlore.dev>
References: <189338@nixpkgs.nixlore.dev> <189338.patch.4a74e239b5fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189338#discussion_r990487161
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
> @@ -4,34 +4,40 @@ let
> [...]
> +          url = "https://storage.googleapis.com/dart-archive/channels/stable/release/${dartVersion}/sdk/dartsdk-linux-x64-release.zip";
> +          sha256 = dartHash;
> +        };
>        };
>      };
> +    src = fetchurl {
> +      url = "https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_${version}-stable.tar.xz";
> +      sha256 = hash;

```suggestion
      inherit hash;
```
