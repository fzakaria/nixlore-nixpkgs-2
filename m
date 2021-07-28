From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtscrcpy: init at 1.7.0
Date: Wed, 28 Jul 2021 07:38:53 +0000
Message-ID: <131674.rc678052379@nixpkgs.nixlore.dev>
In-Reply-To: <131674.patch.d896f0d8e02d@nixpkgs.nixlore.dev>
References: <131674@nixpkgs.nixlore.dev> <131674.patch.d896f0d8e02d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131674#discussion_r678052379
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/qtscrcpy/default.nix b/pkgs/misc/qtscrcpy/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin/
> +    pwd
> +    cp ../output/linux/release/QtScrcpy $out/bin/
> +    cp ${src}/third_party/scrcpy-server $out/
> +
> +    mkdir -p $out/share/pixmaps/
> +    cp ${src}/backup/logo.png $out/share/pixmaps/${pname}.png

```suggestion
    runHook preInstall
    install -Dm755 ../output/linux/release/QtScrcpy -t $out/bin
    install -Dm644 ../backup/logo.png $out/share/pixmaps/${pname}.png
    install -Dm644 ../third_party/scrcpy-server -t $out/share/${pname}
    cp -a ../keymap ../config $out/share/${pname}/
```
