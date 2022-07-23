From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] furtherhance: init at 1.6.0
Date: Sat, 23 Jul 2022 12:51:38 +0000
Message-ID: <182405.rc928120298@nixpkgs.nixlore.dev>
In-Reply-To: <182405.patch.ff81b059498d@nixpkgs.nixlore.dev>
References: <182405@nixpkgs.nixlore.dev> <182405.patch.ff81b059498d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182405#discussion_r928120298
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/furtherance/default.nix b/pkgs/applications/misc/furtherance/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  preInstall = ''
> +    chmod +x ../build-aux/meson/postinstall.py
> +    patchShebangs ../build-aux/meson/postinstall.py
> +    substituteInPlace ../build-aux/meson/postinstall.py \
> +      --replace /usr/local $out

This substitution is not necessary, it is only used as a [fallback](https://github.com/lakoliu/Furtherance/blob/996f669796e83f08fd92506441e0340c0f393f61/build-aux/meson/postinstall.py#L6) – Meson [will](https://mesonbuild.com/Reference-manual_builtin_meson.html#mesonadd_install_script) [always](https://github.com/mesonbuild/meson/blob/2e3ac3eec00f32dabcfc470cd4c1090303d08e58/mesonbuild/minstall.py#L646) set `MESON_INSTALL_PREFIX` correctly.
