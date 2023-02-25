From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreboot-configurator: 2022-08-22 -> 2023-01-17, use pkexec instead of sudo.
Date: Sat, 25 Feb 2023 15:41:42 +0000
Message-ID: <217842.rc1117940549@nixpkgs.nixlore.dev>
In-Reply-To: <217842.patch.4a622549c7f8@nixpkgs.nixlore.dev>
References: <217842@nixpkgs.nixlore.dev> <217842.patch.4a622549c7f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217842#discussion_r1117940549
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreboot-configurator/default.nix b/pkgs/tools/misc/coreboot-configurator/default.nix
> @@ -3,34 +3,43 @@
> [...]
>    nativeBuildInputs = [ inkscape meson ninja pkg-config wrapQtAppsHook ];
>    buildInputs = [ yaml-cpp qtbase qtsvg ];
>  
>    postPatch = ''
>      substituteInPlace src/application/*.cpp \
> -      --replace '/usr/bin/pkexec' 'sudo' \
> -      --replace '/usr/bin/systemctl' 'systemctl' \
> +      --replace '/usr/bin/pkexec' '${pkexecPath}' \

Would it be possible to load this from `$PATH`? That would avoid needing to pass in the absolute path as an argument.
