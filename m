From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart-sass: init at 1.62.1
Date: Wed, 03 May 2023 19:08:27 +0000
Message-ID: <229518.rc1184138915@nixpkgs.nixlore.dev>
In-Reply-To: <229518.patch.5914055503be@nixpkgs.nixlore.dev>
References: <229518@nixpkgs.nixlore.dev> <229518.patch.5914055503be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229518#discussion_r1184138915
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/dart-sass/default.nix b/pkgs/development/tools/misc/dart-sass/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    runHook preConfigure
> +    dart pub get --offline
> +    runHook postConfigure
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    dart compile exe -o ./bin/sass.exe --define=version=${finalAttrs.version} ./bin/sass.dart

```suggestion
    dart compile exe --define=version=${finalAttrs.version} ./bin/sass.dart
```

I think we can omit this, as it already is the default.
