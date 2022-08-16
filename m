From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yabai: 3.3.10 -> 4.0.1
Date: Tue, 16 Aug 2022 16:03:26 +0000
Message-ID: <186108.rc946974942@nixpkgs.nixlore.dev>
In-Reply-To: <186108.patch.4132b7e11874@nixpkgs.nixlore.dev>
References: <186108@nixpkgs.nixlore.dev> <186108.patch.4132b7e11874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186108#discussion_r946974942
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
> @@ -1,16 +1,25 @@
> [...]
>  
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace 'xcrun clang' clang \
> +  '' + lib.optionalString (stdenv.system == "aarch64-darwin") ''
> +      --replace "-arch x86_64" ""
> +  '' + lib.optionalString (stdenv.system == "x86_64-darwin") ''
> +    --replace "-arch arm64e" ""

```suggestion
    --replace "-arch arm64e" "" \
```
