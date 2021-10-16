From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Sat, 16 Oct 2021 17:01:21 +0000
Message-ID: <141883.rc730287479@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r730287479
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -0,0 +1,400 @@
> [...]
> +      ++ lib.optional (compareVersion "5.15.0" < 0) "-system-libjpeg"
> +
> +      ++ [
> +      "-system-libpng"
> +    ] ++ lib.optional withGtk3 "-gtk"
> +      ++ lib.optional (compareVersion "5.9.0" >= 0) "-inotify"
> +      ++ lib.optionals (compareVersion "5.10.0" >= 0) [
> +      # Without these, Qt stops working on kernels < 3.17. See:

```suggestion
      "-inotify"
      # Without these, Qt stops working on kernels < 3.17. See:
```
