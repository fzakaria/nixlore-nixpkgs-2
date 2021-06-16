From: "laikq" <laikq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veusz: init at 3.3.1
Date: Wed, 16 Jun 2021 11:33:22 +0000
Message-ID: <93897.rc652601619@nixpkgs.nixlore.dev>
In-Reply-To: <93897.rc652119212@nixpkgs.nixlore.dev>
References: <93897@nixpkgs.nixlore.dev> <93897.rc652119212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93897#discussion_r652601619
X-GitHub-Login: laikq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/veusz/default.nix b/pkgs/applications/graphics/veusz/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  nativeBuildInputs = [ wrapQtAppsHook python3Packages.sip ];
> +
> +  buildInputs = [ qtbase ];
> +
> +  dontWrapQtApps = true;
> +  preFixup = ''
> +    wrapQtApp "$out/bin/veusz"
> +  '';

If I comment out these lines, I get the error
```
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
```
I'm fairly certain this is because `wrapQtAppsHook` ignores non-ELF executables (and veusz is a `/bin/bash -e` script), as described in the manual [here](https://nixos.org/manual/nixpkgs/stable/#qt-runtime-dependencies).
