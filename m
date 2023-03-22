From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gptfdisk: fix darwin build
Date: Wed, 22 Mar 2023 17:17:18 +0000
Message-ID: <222514.rc1145168702@nixpkgs.nixlore.dev>
In-Reply-To: <222514.patch.f0d2d3cb9e03@nixpkgs.nixlore.dev>
References: <222514@nixpkgs.nixlore.dev> <222514.patch.f0d2d3cb9e03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222514#discussion_r1145168702
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/gptfdisk/default.nix b/pkgs/tools/system/gptfdisk/default.nix
> @@ -30,10 +30,14 @@ stdenv.mkDerivation rec {
>        "-mmacosx-version-min=10.4" "-mmacosx-version-min=10.6"
>      substituteInPlace Makefile.mac --replace \
>        " -arch i386" ""
> +    substituteInPlace Makefile.mac --replace \
> +      "-arch x86_64" ""
> +    substituteInPlace Makefile.mac --replace \
> +      "-arch arm64" ""

```suggestion
      " -arch i386" "" \
      " -arch x86_64" "" \
      " -arch arm64" ""
```
