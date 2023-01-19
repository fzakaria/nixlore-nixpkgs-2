From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] draft: per-dso .so resolution cache on glibc
Date: Thu, 19 Jan 2023 13:24:43 +0000
Message-ID: <207893.rc1081254590@nixpkgs.nixlore.dev>
In-Reply-To: <207893.patch.f45568c82b85@nixpkgs.nixlore.dev>
References: <207893@nixpkgs.nixlore.dev> <207893.patch.f45568c82b85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207893#discussion_r1081254590
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -163,7 +163,8 @@ stdenv.mkDerivation rec {
>      ++ lib.optional libiscsiSupport "--enable-libiscsi"
>      ++ lib.optional smbdSupport "--smbd=${samba}/bin/smbd"
>      ++ lib.optional uringSupport "--enable-linux-io-uring"
> -    ++ lib.optional canokeySupport "--enable-canokey";
> +    ++ lib.optional canokeySupport "--enable-canokey"
> +    ++ lib.optional docSupport "--enable-docs";

this cleanup should maybe go in another commit?
