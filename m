From: "cireu" <cireu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Fri, 27 Nov 2020 18:32:19 +0000
Message-ID: <104658.rc531727327@nixpkgs.nixlore.dev>
In-Reply-To: <104658.rc529537456@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.rc529537456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r531727327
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

The flags is defined here https://github.com/fcitx/fcitx5/blob/e24005720db378534fb92129e7f168d3186fe3fc/src/lib/fcitx-utils/Fcitx5Macros.cmake#L59

used by all fcitx5 plugin(if they use cmake and macro `fcitx5_export_module`)
