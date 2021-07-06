From: "dan4ik605743" <dan4ik605743@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yandex-browser: init at 21.5.3.753-1
Date: Tue, 06 Jul 2021 04:47:42 +0000
Message-ID: <128940.rc664232372@nixpkgs.nixlore.dev>
In-Reply-To: <128940.rc664162660@nixpkgs.nixlore.dev>
References: <128940@nixpkgs.nixlore.dev> <128940.rc664162660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128940#discussion_r664232372
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/yandex-browser/default.nix b/pkgs/applications/networking/browsers/yandex-browser/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +    stdenv.cc.cc.lib
> +  ];
> +
> +  unpackPhase = ''
> +    mkdir -p $TMP/ya $out/bin
> +    cp $src $TMP/ya.deb
> +    ar vx ya.deb
> +    tar --no-overwrite-dir -xvf data.tar.xz -C $TMP/ya/

@SuperSandro2000 You thought I wasn't trying. There is an error with the files. The --no-overwrite-dir flag is required. Therefore, you need to leave it as it is. Other options 0.
