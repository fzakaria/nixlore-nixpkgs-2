From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter: add darwin support
Date: Wed, 05 Jul 2023 10:27:26 +0000
Message-ID: <210067.rc1252899401@nixpkgs.nixlore.dev>
In-Reply-To: <210067.r1514141743@nixpkgs.nixlore.dev>
References: <210067@nixpkgs.nixlore.dev> <210067.r1514141743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210067#discussion_r1252899401
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/patches/flutter310/move-cache.patch b/pkgs/development/compilers/flutter/patches/flutter310/move-cache.patch
> @@ -0,0 +1,152 @@
> [...]
> ++      return _fileSystem.directory(platform.environment['FLUTTER_CACHE_DIR']);
> ++    }
> ++
> +     if (_rootOverride != null) {
> +       return _fileSystem.directory(_fileSystem.path.join(_rootOverride!.path, 'bin', 'cache'));
> +     } else {
> +-      return _fileSystem.directory(_fileSystem.path.join(flutterRoot!, 'bin', 'cache'));
> ++      return _fileSystem.directory(_fileSystem.path.join(globals.fsUtils.homeDirPath!, '.cache', 'flutter'));

What's the point of changing it? Wouldn't FLUTTER_CACHE_DIR will be set anyway?
