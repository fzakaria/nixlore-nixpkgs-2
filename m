From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-configurator: init at 2022-08-22
Date: Sat, 01 Oct 2022 20:43:59 +0000
Message-ID: <193372.rc985142809@nixpkgs.nixlore.dev>
In-Reply-To: <193372.rc982905199@nixpkgs.nixlore.dev>
References: <193372@nixpkgs.nixlore.dev> <193372.rc982905199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193372#discussion_r985142809
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreboot-configurator/default.nix b/pkgs/tools/misc/coreboot-configurator/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ inkscape meson ninja pkg-config qt5.wrapQtAppsHook ];
> +  buildInputs = [ libyamlcpp qt5.qtbase qt5.qtsvg ];
> +
> +  postPatch = ''
> +    substituteInPlace src/application/*.cpp \
> +      --replace '/usr/bin/pkexec' '/run/wrappers/bin/sudo' \

Do we really must use a full path and cannot rely to resolve this via PATH?
