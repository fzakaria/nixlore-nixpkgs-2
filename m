From: "yeoldegrove" <yeoldegrove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debootstrap: fix up paths to {gpgv}
Date: Tue, 26 Oct 2021 07:04:58 +0000
Message-ID: <142400.rc736212560@nixpkgs.nixlore.dev>
In-Reply-To: <142400.rc735868699@nixpkgs.nixlore.dev>
References: <142400@nixpkgs.nixlore.dev> <142400.rc735868699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142400#discussion_r736212560
X-GitHub-Login: yeoldegrove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/debootstrap/default.nix b/pkgs/tools/misc/debootstrap/default.nix
> @@ -35,6 +36,7 @@ in stdenv.mkDerivation rec {
>        --replace 'CHROOT_CMD="chroot '  'CHROOT_CMD="${coreutils}/bin/chroot ' \
>        --replace 'CHROOT_CMD="unshare ' 'CHROOT_CMD="${util-linux}/bin/unshare ' \
>        --replace /usr/bin/dpkg ${dpkg}/bin/dpkg \
> +      --replace 'gpgv --version' '${gnupg1}/bin/gpgv --version' \

You are completely right. This line is not needed. I removed it.
