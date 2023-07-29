From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iio-sensor-proxy: 3.0 -> 3.5, cleanup
Date: Sat, 29 Jul 2023 21:38:33 +0000
Message-ID: <245773.rc1278429100@nixpkgs.nixlore.dev>
In-Reply-To: <245773.patch.8761d9dbd597@nixpkgs.nixlore.dev>
References: <245773@nixpkgs.nixlore.dev> <245773.patch.8761d9dbd597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245773#discussion_r1278429100
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iio-sensor-proxy/default.nix b/pkgs/os-specific/linux/iio-sensor-proxy/default.nix
> @@ -1,51 +1,57 @@
> [...]
> -    ./autogen.sh --prefix=$out \
> -      --with-udevrulesdir=$out/lib/udev/rules.d \
> -      --with-systemdsystemunitdir=$out/lib/systemd/system
> -
> -    runHook postConfigure
> +  postPatch = ''
> +    # upstream meson.build currently doesn't have an option to change the default polkit dir
> +    sed -i -Ee "s|polkit_policy_directory|'$out/share/polkit-1/actions'|g;" data/meson.build

you shuold use `substituteInPlace` here instead of `sed`
