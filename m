From: "tekeri" <tekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ofono: allow users to change configuration via /etc
Date: Mon, 23 Aug 2021 11:58:05 +0000
Message-ID: <134123.rc693906520@nixpkgs.nixlore.dev>
In-Reply-To: <134123.rc693359796@nixpkgs.nixlore.dev>
References: <134123@nixpkgs.nixlore.dev> <134123.rc693359796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134123#discussion_r693906520
X-GitHub-Login: tekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ofono/default.nix b/pkgs/tools/networking/ofono/default.nix
> @@ -46,6 +46,10 @@ stdenv.mkDerivation rec {
>      "--enable-external-ell"
>    ];
>  
> +  installFlags = [
> +    "SYSCONFDIR=${placeholder "out"}/etc"
> +  ];
> +
>    postInstall = ''

nix-build try to `mkdir -p /etc/ofono` and failed with the `configureFlags = [ "--sysconfdir=/etc" ]`.

output
```installing
install flags: SHELL=/nix/store/xvvgw9sb8wk6d2c0j3ybn7sll67s3s4z-bash-4.4-p23/bin/bash gsettingsschemadir=/nix/store/5lswng3mabl82ykhy83s3xsxcnclsi8k-ofono-1.32/share/gsettings-schemas/ofono-1.32/glib-2.0/schemas/ pkgconfigdir=/nix/store/k35cz4wimj7rjq2rj5rl05ynw8fcni92-ofono-1.32-dev/lib/pkgconfig m4datadir=/nix/store/k35cz4wimj7rjq2rj5rl05ynw8fcni92-ofono-1.32-dev/share/aclocal aclocaldir=/nix/store/k35cz4wimj7rjq2rj5rl05ynw8fcni92-ofono-1.32-dev/share/aclocal SYSCONFDIR=/nix/store/5lswng3mabl82ykhy83s3xsxcnclsi8k-ofono-1.32/etc install
make --no-print-directory install-am
/nix/store/xs38mci2dj4isxayifazwdma1dk9w9bl-coreutils-8.32/bin/mkdir -p ‘/nix/store/5lswng3mabl82ykhy83s3xsxcnclsi8k-ofono-1.32/sbin’
/nix/store/xvvgw9sb8wk6d2c0j3ybn7sll67s3s4z-bash-4.4-p23/bin/bash ./libtool   --mode=install /nix/store/xs38mci2dj4isxayifazwdma1dk9w9bl-coreutils-8.32/bin/install -c src/ofonod ‘/nix/store/5lswng3mabl82ykhy83s3xsxcnclsi8k-ofono-1.32/sbin’
libtool: install: /nix/store/xs38mci2dj4isxayifazwdma1dk9w9bl-coreutils-8.32/bin/install -c src/ofonod /nix/store/5lswng3mabl82ykhy83s3xsxcnclsi8k-ofono-1.32/sbin/ofonod
/nix/store/xs38mci2dj4isxayifazwdma1dk9w9bl-coreutils-8.32/bin/mkdir -p ‘/etc/ofono’
/nix/store/xs38mci2dj4isxayifazwdma1dk9w9bl-coreutils-8.32/bin/mkdir: cannot create directory ‘/etc/ofono’: Permission denied
make[2]: *** [Makefile:4175: install-dist_confDATA] Error 1
make[1]: *** [Makefile:4803: install-am] Error 2
make: *** [Makefile:4796: install] Error 2
builder for ‘/nix/store/y1w0h5gq0zhfj85d3pb4s903n1q8lync-ofono-1.32.drv’ failed with exit code 2
error: build of ‘/nix/store/y1w0h5gq0zhfj85d3pb4s903n1q8lync-ofono-1.32.drv’ failed
```
BTW, `strings result/bin/ofonod | grep /etc` still shows a hardcoded path to `/nix/store/.../etc/ofono` but it turned out to be a symlink to `/etc/ofono` and it works without this PR... 🤔
... https://github.com/NixOS/nixpkgs/pull/109109 has fixed my problem.
Thanks anyway.
