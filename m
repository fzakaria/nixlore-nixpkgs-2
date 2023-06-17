From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildFlutterApplication: Wrap buildDartApplication
Date: Sat, 17 Jun 2023 12:35:15 +0000
Message-ID: <231483.rc1233038447@nixpkgs.nixlore.dev>
In-Reply-To: <231483.rc1199212955@nixpkgs.nixlore.dev>
References: <231483@nixpkgs.nixlore.dev> <231483.rc1199212955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231483#discussion_r1233038447
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
> @@ -29,131 +17,54 @@ let
> [...]
> 
> -    passthru = {
> -      inherit (deps) depsListFile;
> -    };
> -  });
> +    # remove stuff like /build/source/packages/ubuntu_desktop_installer/linux/flutter/ephemeral
> +    for f in $(find $out/app -executable -type f); do
> +      if patchelf --print-rpath "$f" | grep /build; then # this ignores static libs (e,g. libapp.so) also

What is brittle? The hardcoded `/build` or the method in general? If the latter, how else can we work around this issue? Ideally it should be fixed upstream.

I will make the suggested change in another PR, as I think it is beyond the scope of this one, which is mainly a refactor.
