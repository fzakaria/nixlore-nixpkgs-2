From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apktool: 2.8.0 -> 2.8.1 and use free aapt
Date: Tue, 25 Jul 2023 10:01:38 +0000
Message-ID: <245029.rc1273301942@nixpkgs.nixlore.dev>
In-Reply-To: <245029.patch.a660f5bcb50f@nixpkgs.nixlore.dev>
References: <245029@nixpkgs.nixlore.dev> <245029.patch.a660f5bcb50f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245029#discussion_r1273301942
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/aapt/default.nix b/pkgs/development/tools/aapt/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      urlAndHash =
> +        if stdenvNoCC.isLinux then {
> +          url = "https://dl.google.com/android/maven2/com/android/tools/build/aapt2/${version}/aapt2-${version}-linux.jar";
> +          hash = "sha256-P8eVIS6zaZGPh4Z7SXUiLtZaX1YIsSmGOdvF6Xb1WHI=";
> +        } else if stdenvNoCC.isDarwin then {
> +          url = "https://dl.google.com/android/maven2/com/android/tools/build/aapt2/${version}/aapt2-${version}-osx.jar";
> +          hash = "sha256-hDfEPk3IJt+8FbRVEiHQbn24vsuOe6m36UcQsT6tGsQ=";
> +        } else throw "Unsupport platform";

```suggestion
        } else throw "Unsupport platform: ${stdenv.system}";
```
