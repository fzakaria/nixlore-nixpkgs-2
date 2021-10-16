From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Sat, 16 Oct 2021 16:56:04 +0000
Message-ID: <141883.rc730286895@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r730286895
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtwebkit.nix b/pkgs/development/libraries/qt-6/modules/qtwebkit.nix
> @@ -0,0 +1,73 @@
> [...]
> +  ++ lib.optional (!stdenv.isDarwin) ''-DNIXPKGS_LIBUDEV="${lib.getLib systemd}/lib/libudev"'';
> +
> +  doCheck = false; # fails 13 out of 13 tests (ctest)
> +
> +  # Hack to avoid TMPDIR in RPATHs.
> +  preFixup = ''
> +    rm -rf "$(pwd)"
> +    mkdir "$(pwd)"

```suggestion
    rm -rf "$PWD"
    mkdir "$PWD"
```
