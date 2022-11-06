From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GNOME Updates
Date: Sun, 06 Nov 2022 03:30:56 +0000
Message-ID: <199709.rc1014763120@nixpkgs.nixlore.dev>
In-Reply-To: <199709.rc1014656152@nixpkgs.nixlore.dev>
References: <199709@nixpkgs.nixlore.dev> <199709.rc1014656152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199709#discussion_r1014763120
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/libgovirt/default.nix b/pkgs/applications/virtualization/libgovirt/default.nix
> @@ -11,13 +11,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "libgovirt";
> -  version = "0.3.8";
> +  version = "0.3.9";

Since this is ported to libsoup-3, I think virt-viewer will be affected: https://gitlab.com/virt-viewer/virt-viewer/-/issues/88

We have three options: (I didn't really test):

- A. Drop the libgovirt bump
- B. Patch virt-viewer to use rest-1.0 (the [Arch](https://github.com/archlinux/svntogit-community/blob/packages/virt-viewer/trunk/rest.diff) way)
- C. Disable govirt for virt-viewer (the [Fedora](https://src.fedoraproject.org/rpms/virt-viewer/c/1c755670cc41e20ae28ff50f51d0e7162ffddf07?branch=rawhide) way)
