From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-trimmer: init at 0.7.1
Date: Wed, 13 Jul 2022 12:11:15 +0000
Message-ID: <179817.rc920002597@nixpkgs.nixlore.dev>
In-Reply-To: <179817.rc913187375@nixpkgs.nixlore.dev>
References: <179817@nixpkgs.nixlore.dev> <179817.rc913187375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179817#discussion_r920002597
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/video-trimmer/default.nix b/pkgs/applications/video/video-trimmer/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  # delete unused postinstall.py line
> +  postPatch = ''
> +    sed -i '/postinstall.py/d' meson.build
> +  '';
> +
> +  postInstall = ''
> +    glib-compile-schemas $out/share/glib-2.0/schemas

It would not be in dconf-editor unless you specifically added it to `XDG_DATA_DIRS`, see https://github.com/NixOS/nixpkgs/issues/33277. The important thing is that there is `gschemas.compiled` file in the output directory.
