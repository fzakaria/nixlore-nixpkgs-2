From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systemd: 249 -> 250
Date: Sat, 05 Mar 2022 17:58:45 +0000
Message-ID: <156096.rc820131894@nixpkgs.nixlore.dev>
In-Reply-To: <156096.rc820119051@nixpkgs.nixlore.dev>
References: <156096@nixpkgs.nixlore.dev> <156096.rc820119051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156096#discussion_r820131894
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -435,7 +460,12 @@ stdenv.mkDerivation {
>      "-Dsmack=true"
>      "-Db_pie=true"
>      "-Dinstall-sysconfdir=false"
> -    "-Defi-ld=${stdenv.cc.bintools.targetPrefix}ld"
> +    "-Defi-ld=gold"

Yes. In systemd v249.7 the variable was used to invoke the linker directly (see [meson.build](https://github.com/systemd/systemd-stable/blob/v249.7/src/boot/efi/meson.build#L276)), so that's why `ld` was valid and defaulted to `bfd`.

In systemd v250.3 it's passed to `-fuse-ld` instead. [meson.build](https://github.com/systemd/systemd-stable/blob/v250.3/src/boot/efi/meson.build#L52)

Actually, because of these new semantics, we can just drop the option. It will figure out the default linker by itself, or use `bfd` if it's anything other than `bfd` or `gold`.
