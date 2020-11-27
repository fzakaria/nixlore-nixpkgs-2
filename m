From: "cireu" <cireu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Fri, 27 Nov 2020 18:29:20 +0000
Message-ID: <104658.rc531726563@nixpkgs.nixlore.dev>
In-Reply-To: <104658.rc529537456@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.rc529537456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r531726563
X-GitHub-Login: cireu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-lua.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-lua.nix
> @@ -0,0 +1,37 @@
> [...]
> +    owner = "fcitx5-lua";
> +    rev = "${version}";
> +    sha256 = "sha256-ABQS2DaOpkjyMla9V3CU87PlreRnB4KXNan2PjJ7vWU=";
> +  };
> +
> +  # More hacks
> +  preInstall = ''
> +    sed -i "s#${fcitx5}#$out#g" src/addonloader/cmake_install.cmake

How do you add these flags?

I think you should use property 

```
cmakeFlags = [ "-DFEM_INCLUDE_INSTALL_DIR=${out}/include" "-DFEM_LIB_INSTALL_DIR=${out}/lib" ]
```

for the argument of mkDerivation.
