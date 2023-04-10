From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kuro: init at 9.0.0
Date: Mon, 10 Apr 2023 07:05:16 +0000
Message-ID: <211022.rc1161491040@nixpkgs.nixlore.dev>
In-Reply-To: <211022.patch.76fc5cb1e421@nixpkgs.nixlore.dev>
References: <211022@nixpkgs.nixlore.dev> <211022.patch.76fc5cb1e421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211022#discussion_r1161491040
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kuro/default.nix b/pkgs/applications/misc/kuro/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    # resources
> +    mkdir -p "$out/share/lib/kuro"
> +    cp -r ./deps/kuro/dist/*-unpacked/{locales,resources{,.pak}} "$out/share/lib/kuro"
> +
> +    # icons
> +    for size in 16x16 24x24 32x32 48x48 64x64 72x72 96x96 128x128 192x192 256x256 512x512 1024x1024; do
> +      install -Dm644 ./deps/kuro/static/Icon.png $out/share/icons/hicolor/$size/apps/kuro.png
> +    done

Pretty sure that a single icon file does not fit all sizes.
