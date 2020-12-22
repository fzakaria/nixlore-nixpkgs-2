From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microdnf: init at 3.6.0, libdnf: init at 0.55.2
Date: Tue, 22 Dec 2020 19:24:43 +0000
Message-ID: <107348.rc547464353@nixpkgs.nixlore.dev>
In-Reply-To: <107348.patch.dd5ffa7b94a1@nixpkgs.nixlore.dev>
References: <107348@nixpkgs.nixlore.dev> <107348.patch.dd5ffa7b94a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107348#discussion_r547464353
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/libdnf/default.nix b/pkgs/tools/package-management/libdnf/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace "enable_testing()" "" \
> +      --replace "add_subdirectory(tests)" ""
> +  '';
> +
> +  configurePhase = ''
> +    cmake . -DCMAKE_INSTALL_PREFIX=$out -DWITH_ZCHUNK=OFF -DWITH_GTKDOC=OFF -DWITH_HTML=OFF -DWITH_BINDINGS=OFF

Please use ``cmakeFlags`` instead of overwriting the configurePhase.
