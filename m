From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnonograms: init at 1.4.5
Date: Wed, 12 May 2021 10:24:30 +0000
Message-ID: <122625.rc630917025@nixpkgs.nixlore.dev>
In-Reply-To: <122625.rc630820758@nixpkgs.nixlore.dev>
References: <122625@nixpkgs.nixlore.dev> <122625.rc630820758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122625#discussion_r630917025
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

Looks like unlike most apps, the app just gracefully handles the cases when schema is not installed and will not store settings:

https://github.com/jeremypw/gnonograms/blob/18544494ef007392e36bb4e295500cd31ad4e70a/src/Controller.vala#L89-L91
