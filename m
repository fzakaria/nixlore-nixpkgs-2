From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Ipu6 continuation
Date: Fri, 07 Apr 2023 14:50:55 +0000
Message-ID: <225160.rc1160755119@nixpkgs.nixlore.dev>
In-Reply-To: <225160.patch.62c69e9f3a73@nixpkgs.nixlore.dev>
References: <225160@nixpkgs.nixlore.dev> <225160.patch.62c69e9f3a73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225160#discussion_r1160755119
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/ipu6-camera-bins/default.nix b/pkgs/os-specific/linux/firmware/ipu6-camera-bins/default.nix
> @@ -10,17 +13,19 @@
> [...]
> -    hash = "sha256-XPT3dbV6Kl1/TEeiQESF4Q4s95hjtiv4VLlqlahQXqE=";
> +    rev = "276859fc6de83918a32727d676985ec40f31af2b";
> +    hash = "sha256-QnedM2UBbGyd2wIF762Mi+VkDZYtC6MifK4XGGxlUzw=";
>    };
>  
>    sourceRoot = "source/${ipuVersion}";
>  
> +  nativeBuildInputs = [ autoPatchelfHook stdenv.cc.cc.lib expat zlib ];

```suggestion
  nativeBuildInputs = [
    autoPatchelfHook
    stdenv.cc.cc.lib
    expat
    zlib
  ];
```

Expand the list.
