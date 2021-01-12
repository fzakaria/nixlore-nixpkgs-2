From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxc: 4.0.5 -> 4.0.6
Date: Tue, 12 Jan 2021 02:18:43 +0000
Message-ID: <109071.rc555467718@nixpkgs.nixlore.dev>
In-Reply-To: <109071.patch.40d00ff00553@nixpkgs.nixlore.dev>
References: <109071@nixpkgs.nixlore.dev> <109071.patch.40d00ff00553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109071#discussion_r555467718
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lxc/default.nix b/pkgs/os-specific/linux/lxc/default.nix
> @@ -41,10 +40,10 @@ stdenv.mkDerivation rec {
>      "--disable-api-docs"
>      "--with-init-script=none"
>      "--with-distro=nixos" # just to be sure it is "unknown"
> -  ] ++ optional (libapparmor != null) "--enable-apparmor"
> -    ++ optional (libselinux != null) "--enable-selinux"
> -    ++ optional (libseccomp != null) "--enable-seccomp"
> -    ++ optional (libcap != null) "--enable-capabilities"
> +  ] ++ lib.optional (libapparmor != null) "--enable-apparmor"

Shouldn't this be flags like withAppArmor?
