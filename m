From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Sat, 16 Oct 2021 17:01:01 +0000
Message-ID: <141883.rc730287441@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r730287441
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -0,0 +1,400 @@
> [...]
> +      # Without these, Qt stops working on kernels < 3.17. See:
> +      # https://github.com/NixOS/nixpkgs/issues/38832
> +      "-no-feature-renameat2"
> +      "-no-feature-getentropy"
> +    ] ++ lib.optionals (compareVersion "5.12.1" < 0) [
> +      # use -xkbcommon and -xkbcommon-evdev for versions before 5.12.1
> +      "-system-xkbcommon"
> +      "-xkbcommon-evdev"

```suggestion
```
