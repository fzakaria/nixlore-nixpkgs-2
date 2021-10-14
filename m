From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ventoy-bin: 1.0.51 -> 1.0.56
Date: Thu, 14 Oct 2021 23:21:43 +0000
Message-ID: <141616.rc729413533@nixpkgs.nixlore.dev>
In-Reply-To: <141616.patch.a5a890e252f2@nixpkgs.nixlore.dev>
References: <141616@nixpkgs.nixlore.dev> <141616.patch.a5a890e252f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141616#discussion_r729413533
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/ventoy-bin/default.nix b/pkgs/tools/cd-dvd/ventoy-bin/default.nix
> @@ -1,24 +1,41 @@
>  { lib, stdenv, fetchurl, fetchpatch
>  , autoPatchelfHook, makeWrapper
>  , hexdump, exfat, dosfstools, e2fsprogs, xz, util-linux, bash, parted
> +, withGtk2 ? true, gtk2 ? null, gnome2 ? null
> +, withGtk3 ? true, gtk3 ? null
> +, withQt5 ? true, qt5 ? null

no `? null`'s needed

i dont think we want/need the gtk2 gui, please dont install it (i wonder why they even made it)

qt5 should probably be set to false as you use `defaultGuiType`
