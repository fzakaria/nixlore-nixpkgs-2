From: "Yureien" <Yureien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: init at 1.5.6
Date: Fri, 08 Jul 2022 12:17:48 +0000
Message-ID: <176819.rc916761080@nixpkgs.nixlore.dev>
In-Reply-To: <176819.rc916751331@nixpkgs.nixlore.dev>
References: <176819@nixpkgs.nixlore.dev> <176819.rc916751331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176819#discussion_r916761080
X-GitHub-Login: Yureien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fastfetch/default.nix b/pkgs/tools/misc/fastfetch/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  buildInputs = runtimeDependencies ++ [ xorg.libX11 opencl-headers ];
> +
> +  LD_LIBRARY_PATH = lib.makeLibraryPath runtimeDependencies;
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/fastfetch --prefix LD_LIBRARY_PATH : "${LD_LIBRARY_PATH}"
> +    wrapProgram $out/bin/flashfetch --prefix LD_LIBRARY_PATH : "${LD_LIBRARY_PATH}"

I tried using autopatchElf to modify the DT_RPATH of the executable but seems like in some cases (DBUS to be specific, atleast the for now), it's not able to find the library via dlopen.
