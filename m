From: "vanbeast" <vanbeast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eddie-ui: init at 2.20.0
Date: Sat, 28 Nov 2020 07:14:09 +0000
Message-ID: <105195.rc531973523@nixpkgs.nixlore.dev>
In-Reply-To: <105195.rc531825730@nixpkgs.nixlore.dev>
References: <105195@nixpkgs.nixlore.dev> <105195.rc531825730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105195#discussion_r531973523
X-GitHub-Login: vanbeast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/eddie-ui/default.nix b/pkgs/applications/networking/eddie-ui/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    else "x64";
> +  src = fetchFromGitHub {
> +    owner = "AirVPN";
> +    repo = "Eddie";
> +    rev = "2.18.9";
> +    sha256 = "1nvnvy6lskydfrlsrbyk065hl6zxdyivhrynydny1kirz3qmrw61";
> +  };
> +  sourceRoot= "/build/source/src/UI.GTK.Linux.Tray";

If I remove this line, I need to add
`dontUseCmakeConfigure=true;`
Otherwise I get the error:
`CMake Error: The source directory "/build/source" does not appear to contain CMakeLists.txt.`
Also, when I skip configure phase with the option above I have an error while building:
```
/build/source/src/UI.GTK.Linux.Tray/src/main.cpp:22:10: fatal error: libappindicator/app-indicator.h: No such file or directory
   22 | #include <libappindicator/app-indicator.h>
```
Looks like in this case I need to provide some cmake flags manually.
