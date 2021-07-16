From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnonograms: init at 1.4.5
Date: Fri, 16 Jul 2021 09:05:29 +0000
Message-ID: <122625.rc671089302@nixpkgs.nixlore.dev>
In-Reply-To: <122625.rc630820758@nixpkgs.nixlore.dev>
References: <122625@nixpkgs.nixlore.dev> <122625.rc630820758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122625#discussion_r671089302
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gnonograms/default.nix b/pkgs/games/gnonograms/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    repo = "gnonograms";
> +    rev = "v${version}";
> +    sha256 = "1ly3inp6dvjrixdysz5hdfwlhbs49ks0lf8062z2iq6gaf8ivkb2";
> +  };
> +
> +  # Don't update mime/desktop/icon/schemas caches
> +  postPatch = ''
> +    sed -i '/post_install/d' meson.build

Thanks @jtojnar, this is good to know.
It should be fixed now.

Also wow, gsettings is _very_ complex..
