From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fcitx5*: update
Date: Sat, 08 Jan 2022 22:12:19 +0000
Message-ID: <153149.rc780712364@nixpkgs.nixlore.dev>
In-Reply-To: <153149.patch.e3c657125ccd@nixpkgs.nixlore.dev>
References: <153149@nixpkgs.nixlore.dev> <153149.patch.e3c657125ccd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153149#discussion_r780712364
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-rime.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-rime.nix
> @@ -6,22 +6,21 @@
> [...]
>      rev = version;
> -    sha256 = "sha256-DRT4e59sMgS1xOIVx4t8I4aJGPprvRS6CYcNssIU2iY=";
> +    sha256 = "sha256-cossoo/S1AzB5sHA+b2C49a6Uv8iVMYJAd32i9Y1is4=";
>    };
>  
>    cmakeFlags = [
> -    "-DRIME_DATA_DIR=${brise}/share/rime-data"
> +    "-DRIME_DATA_DIR=$out/share/rime-data"

This would be passed as string literals without going through bash expansions.

```suggestion
    "-DRIME_DATA_DIR=${placeholder "out"}/share/rime-data"
```
