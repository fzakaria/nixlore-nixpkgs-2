From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart-sass: init at 1.62.1
Date: Wed, 03 May 2023 19:03:12 +0000
Message-ID: <229518.rc1184134396@nixpkgs.nixlore.dev>
In-Reply-To: <229518.patch.5914055503be@nixpkgs.nixlore.dev>
References: <229518@nixpkgs.nixlore.dev> <229518.patch.5914055503be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229518#discussion_r1184134396
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/dart-sass/default.nix b/pkgs/development/tools/misc/dart-sass/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    install -D ./bin/sass.exe $out/bin/sass
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/sass/dart-sass";
> +    description = "The reference implementation of Sass, written in Dart";
> +    platforms = [ "x86_64-linux" "i686-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];

```suggestion
    inherit (dart.meta) platforms;
```

We can reuse dart's meta here
