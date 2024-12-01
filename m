From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: fix libdevmapper SONAME when onlyLib is on
Date: Sun, 01 Dec 2024 07:56:09 +0000
Message-ID: <243578.rc1864773110@nixpkgs.nixlore.dev>
In-Reply-To: <243578.patch.98fea10888ea@nixpkgs.nixlore.dev>
References: <243578@nixpkgs.nixlore.dev> <243578.patch.98fea10888ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243578#discussion_r1864773110
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/common.nix b/pkgs/os-specific/linux/lvm2/common.nix
> @@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
>      "--with-default-run-dir=/run/lvm"
>      "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
>      "--with-systemd-run=/run/current-system/systemd/bin/systemd-run"
> -  ] ++ lib.optionals (!enableCmdlib) [
> +  ] ++ lib.optionals (!enableCmdlib && !onlyLib) [
>      "--bindir=${placeholder "bin"}/bin"
>      "--sbindir=${placeholder "bin"}/bin"
>      "--libdir=${placeholder "lib"}/lib"

Is the `--libdir` flag not required?
