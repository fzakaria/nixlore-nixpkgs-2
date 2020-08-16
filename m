From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qosmic: init at 1.6.0
Date: Sun, 16 Aug 2020 12:33:29 +0000
Message-ID: <95574.rc471107654@nixpkgs.nixlore.dev>
In-Reply-To: <95574.patch.0e725da522e0@nixpkgs.nixlore.dev>
References: <95574@nixpkgs.nixlore.dev> <95574.patch.0e725da522e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95574#discussion_r471107654
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qosmic/default.nix b/pkgs/applications/graphics/qosmic/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    libjpeg
> +  ];
> +  installPhase = ''
> +    runHook preInstall
> +
> +    INSTALL_ROOT=$out make install
> +    mv $out/usr/bin $out/bin
> +    mv $out/usr/share $out/share

Maybe change

https://github.com/bitsed/qosmic/blob/43c96ab7bf6a7a5c59767c04d6d7868350cac239/qosmic.pro#L5

to be overridable as we did in

https://github.com/corrados/jamulus/pull/247/files#diff-ff31b6d635c626acb697d69ef0e864bdR305-R307

Then our qmakeFlags will work and the whole `installPhase` will be unnecessary.

https://github.com/NixOS/nixpkgs/blob/fc00e14704dc29d16b2e2c0603531ffd04f527a2/pkgs/development/libraries/qt-5/hooks/qmake-hook.sh#L6-L7
