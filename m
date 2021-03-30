From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: fix Qt version number in cmake
Date: Tue, 30 Mar 2021 19:28:45 +0000
Message-ID: <118084.rc604374533@nixpkgs.nixlore.dev>
In-Reply-To: <118084.patch.97904f8424cc@nixpkgs.nixlore.dev>
References: <118084@nixpkgs.nixlore.dev> <118084.patch.97904f8424cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118084#discussion_r604374533
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -230,6 +231,9 @@ qtModule {
>      [Paths]
>      Prefix = ..
>      EOF
> +  '' + lib.optionalString (lib.versions.majorMinor qtCompatVersion == "5.15") ''
> +    # Fix for out-of-sync QtWebEngine and Qt releases (since 5.15.3)
> +    sed 's/${version} /${qtCompatVersion} /' -i "$dev"/lib/cmake/*/*Config.cmake

```suggestion
    sed 's/${version} /${qtCompatVersion} /' -i "$dev"/lib/cmake/*/*Config.cmake
```

This will replace `5.15.3` with `5.15`, is that intended?
