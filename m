From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart-sass: init at 1.62.1
Date: Wed, 03 May 2023 19:12:21 +0000
Message-ID: <229518.rc1184142336@nixpkgs.nixlore.dev>
In-Reply-To: <229518.rc1184138915@nixpkgs.nixlore.dev>
References: <229518@nixpkgs.nixlore.dev> <229518.rc1184138915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229518#discussion_r1184142336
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

Or perhaps, if we're specifying it anyway, we could use `bin/sass` instead (it looks better I think haha)
