From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: fix running EFI VM images on aarch64-darwin
Date: Tue, 08 Nov 2022 13:28:36 +0000
Message-ID: <200106.rc1016633321@nixpkgs.nixlore.dev>
In-Reply-To: <200106.rc1016126672@nixpkgs.nixlore.dev>
References: <200106@nixpkgs.nixlore.dev> <200106.rc1016126672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200106#discussion_r1016633321
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -267,6 +271,7 @@ stdenv.mkDerivation rec {
>        (cfg "runstatedir" "/run")
>  
>        (cfg "init_script" (if isDarwin then "none" else "systemd"))
> +      (cfg "qemu_datadir" (if isDarwin then "${qemu}/share/qemu" else ""))

I looked at the libvirt source before making the PR -- if the empty string is passed it uses the default value. I'll post a link shortly.
