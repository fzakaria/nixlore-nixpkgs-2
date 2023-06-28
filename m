From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Udisks 2.10.0
Date: Wed, 28 Jun 2023 20:23:03 +0000
Message-ID: <240403.rc1245716975@nixpkgs.nixlore.dev>
In-Reply-To: <240403.patch.7a8ae42b3bfb@nixpkgs.nixlore.dev>
References: <240403@nixpkgs.nixlore.dev> <240403.patch.7a8ae42b3bfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240403#discussion_r1245716975
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libblockdev/default.nix b/pkgs/development/libraries/libblockdev/default.nix
> @@ -34,8 +27,8 @@ stdenv.mkDerivation rec {
>    ];
>  
>    buildInputs = [
> -    glib udev kmod parted gptfdisk cryptsetup lvm2 dmraid util-linux libbytesize
> -    libndctl nss volume_key libyaml
> +    e2fsprogs glib udev keyutils kmod parted gptfdisk cryptsetup lvm2 dmraid util-linux libbytesize

Reading [NEWS](https://github.com/storaged-project/libblockdev/releases/tag/3.0-1) and [`configure.ac` diff](https://github.com/storaged-project/libblockdev/compare/2.28-1...3.0-1#diff-49473dca262eeab3b4a43002adb08b4db31020d190caaad1594b47f1d5daa810), `dmraid` can likely be removed, other changes of libblockdev look okay.
