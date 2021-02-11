From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vapoursynth: add withPlugins interface
Date: Thu, 11 Feb 2021 08:30:44 +0000
Message-ID: <110365.rc574319465@nixpkgs.nixlore.dev>
In-Reply-To: <110365.rc574120513@nixpkgs.nixlore.dev>
References: <110365@nixpkgs.nixlore.dev> <110365.rc574120513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110365#discussion_r574319465
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vapoursynth/default.nix b/pkgs/development/libraries/vapoursynth/default.nix
> @@ -42,6 +47,60 @@ stdenv.mkDerivation rec {
> [...]
> +            --add-needed libvapoursynth-nix-plugins${ext}
> +        chmod -w $out/lib/libvapoursynth${ext}
> +
> +        rm -r $out/bin
> +        makeWrapper ${vapoursynth}/bin/vspipe $out/bin/vspipe \
> +            --prefix LD_LIBRARY_PATH : $out/lib \
> +            --prefix PYTHONPATH : $out/${python3.sitePackages}
> +      '';

Thanks! I applied the changes and re-added support for python plugins.
