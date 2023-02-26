From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreboot-configurator: 2022-08-22 -> 2023-01-17, use pkexec instead of sudo.
Date: Sun, 26 Feb 2023 15:12:43 +0000
Message-ID: <217842.rc1118102917@nixpkgs.nixlore.dev>
In-Reply-To: <217842.rc1117940549@nixpkgs.nixlore.dev>
References: <217842@nixpkgs.nixlore.dev> <217842.rc1117940549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217842#discussion_r1118102917
X-GitHub-Login: r-vdp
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

@danth good point. I tested this and it seems to work indeed, so I put the path by default now but I left the possibility to override it if needed.
