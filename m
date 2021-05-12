From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnonograms: init at 1.4.5
Date: Wed, 12 May 2021 08:12:28 +0000
Message-ID: <122625.rc630821828@nixpkgs.nixlore.dev>
In-Reply-To: <122625.rc630820758@nixpkgs.nixlore.dev>
References: <122625@nixpkgs.nixlore.dev> <122625.rc630820758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122625#discussion_r630821828
X-GitHub-Login: jtojnar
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

Typically, you would do `patchShebangs meson/post_install.py` in `postPatch` to be able to run the script.
