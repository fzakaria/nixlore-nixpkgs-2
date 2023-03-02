From: "camelpunch" <camelpunch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] microdude: init at 2.3
Date: Thu, 02 Mar 2023 08:54:02 +0000
Message-ID: <219003.rc1122772885@nixpkgs.nixlore.dev>
In-Reply-To: <219003.rc1122542751@nixpkgs.nixlore.dev>
References: <219003@nixpkgs.nixlore.dev> <219003.rc1122542751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219003#discussion_r1122772885
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/microdude/default.nix b/pkgs/applications/audio/microdude/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    substituteInPlace Makefile \
> +      --replace "python3 setup.py install" "" \
> +      --replace gtk-update-icon-cache "gtk-update-icon-cache --ignore-theme-index" \
> +      --replace '/usr/share/$$locale' $out/share/locale
> +    make \

Yup!
