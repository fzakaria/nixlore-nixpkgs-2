From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildFlutterApplication: Wrap buildDartApplication
Date: Fri, 19 May 2023 17:36:02 +0000
Message-ID: <231483.rc1199212955@nixpkgs.nixlore.dev>
In-Reply-To: <231483.patch.2addb67a1408@nixpkgs.nixlore.dev>
References: <231483@nixpkgs.nixlore.dev> <231483.patch.2addb67a1408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231483#discussion_r1199212955
X-GitHub-Login: SuperSandro2000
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

```suggestion
      if patchelf --print-rpath "$f" | grep $NIX_BUILD_TOP; then # this ignores static libs (e,g. libapp.so) also
```
this is brittle, I wouldn't rely on it
