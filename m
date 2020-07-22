From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openhantek6022: init at 3.1.1
Date: Wed, 22 Jul 2020 21:47:04 +0000
Message-ID: <93613.rc459102809@nixpkgs.nixlore.dev>
In-Reply-To: <93613.rc458698698@nixpkgs.nixlore.dev>
References: <93613@nixpkgs.nixlore.dev> <93613.rc458698698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93613#discussion_r459102809
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/openhantek6022/default.nix b/pkgs/applications/science/electronics/openhantek6022/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  nativeBuildInputs = [ cmake makeWrapper ];
> +  buildInputs = [ fftw libusb libglvnd qtbase qttools ];
> +
> +  patches = [ ./cmake-paths.patch ./udev-rules.patch ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/OpenHantek \
> +      --prefix QT_PLUGIN_PATH : ${qtbase}/${qtbase.qtPluginPrefix}

you are right, it is not required. I forgot to remove it after switching from stdenv.mkDerivation to the qt specific one
