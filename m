From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Sun, 24 May 2020 16:23:05 +0000
Message-ID: <88767.rc429652683@nixpkgs.nixlore.dev>
In-Reply-To: <88767.patch.fa88c7e933aa@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.patch.fa88c7e933aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r429652683
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/squeekboard/default.nix b/pkgs/applications/misc/squeekboard/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  '';
> +  installPhase = ''
> +    runHook preInstall && DESTDIR="$out" ninja -C _build install && runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    mkdir -p $out/bin
> +    cp _build/src/squeekboard $out/bin/

There's a `$out/usr/local/share/applications/sm.puri.Squeekboard.desktop` generated with a non-absolute `Exec=squeekboard`, which probably needs to be fixed too.

The weird `/usr/local` stuff probably is due to this derivation not using the meson and ninja setup hooks.
