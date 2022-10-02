From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-configurator: init at 2022-08-22
Date: Sun, 02 Oct 2022 16:03:27 +0000
Message-ID: <193372.rc985260455@nixpkgs.nixlore.dev>
In-Reply-To: <193372.rc982905199@nixpkgs.nixlore.dev>
References: <193372@nixpkgs.nixlore.dev> <193372.rc982905199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193372#discussion_r985260455
X-GitHub-Login: danth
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

Actually it does work using `PATH`. Good suggestion.

It should be working on any distro now, provided that `sudo` is used.

Unfortunately `pkexec` cannot be used on NixOS because by default it prompts for a password on the console. I think the app is assuming that there will be a graphical prompt visible to the user.
