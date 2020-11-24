From: "cireu" <cireu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Tue, 24 Nov 2020 13:17:57 +0000
Message-ID: <104658.rc529537456@nixpkgs.nixlore.dev>
In-Reply-To: <104658.patch.208b419ab518@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.patch.208b419ab518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r529537456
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

set cmake flag `-DFEM_INCLUDE_INSTALL_DIR` and `-DFEM_LIB_INSTALL_DIR` can avoid hack generated files. You also need to substitute the pattern `${FCITX_INSTALL_PKGDATADIR}`  to `$out/share/fcitx5` in `CMakeLists.txt`.
