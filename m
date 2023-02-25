From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubports-click: init at 22-02-2023
Date: Sat, 25 Feb 2023 13:20:11 +0000
Message-ID: <218182.rc1117924491@nixpkgs.nixlore.dev>
In-Reply-To: <218182.patch.e9c3f417dd0f@nixpkgs.nixlore.dev>
References: <218182@nixpkgs.nixlore.dev> <218182.patch.e9c3f417dd0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218182#discussion_r1117924491
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/click/default.nix b/pkgs/development/tools/click/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    export PYTHON_INSTALL_FLAGS="--prefix=$out"
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    cp -r {bin,click_package,build,lib} $out
> +    # cp -r . $out
> +  '';

Don't do this. You're skipping the software's own install methods, which should work perfectly fine with the set flags & variables.

```
installing
install flags: SHELL=/nix/store/561wgc73s0x1250hrgp7jm22hhv7yfln-bash-5.2-p15/bin/bash gsettingsschemadir=/nix/store/ajkwg8bra667by9b4ag2ninx79pvdjbx-click-unstable-2023-02-22/share/gsettings-schemas/click-unstable-2023-02-22/glib-2.0/schemas/ gsettingsschemadir=/nix/store/ajkwg8bra667by9b4ag2ninx79pvdjbx-click-unstable-2023-02-22/share/gsettings-schemas/click-unstable-2023-02-22/glib-2.0/schemas/ gsettingsschemadir=/nix/store/ajkwg8bra667by9b4ag2ninx79pvdjbx-click-unstable-2023-02-22/share/gsettings-schemas/click-unstable-2023-02-22/glib-2.0/schemas/ install
Making install in lib
make[1]: Entering directory '/build/source/lib'
Making install in click
make[2]: Entering directory '/build/source/lib/click'
make  install-am
make[3]: Entering directory '/build/source/lib/click'
make[4]: Entering directory '/build/source/lib/click'
 /nix/store/7w1s50i8yplw2gkpf9hpha6n9vci8g98-coreutils-9.1/bin/mkdir -p '/nix/store/ajkwg8bra667by9b4ag2ninx79pvdjbx-click-unstable-2023-02-22/lib'
 /nix/store/561wgc73s0x1250hrgp7jm22hhv7yfln-bash-5.2-p15/bin/bash ../../libtool   --mode=install /nix/store/7w1s50i8yplw2gkpf9hpha6n9vci8g98-coreutils-9.1/bin/install -c   libclick-0.4.la '/nix/store/ajkwg8bra667by9b4ag2ninx79pvdjbx-click-unstable-2023-02-22/lib'
libtool: install: /nix/store/7w1s50i8yplw2gkpf9hpha6n9vci8g98-coreutils-9.1/bin/install -c .libs/libclick-0.4.so.0.4.0 /nix/store/ajkwg8bra667by9b4ag2ninx79pvdjbx-click-unstable-2023-02-22/lib/libclick-0.4.so.0.4.0
```

```suggestion
```
