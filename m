From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemdMinimal: build without glib
Date: Tue, 27 Oct 2020 18:31:42 +0000
Message-ID: <101792.rc512934824@nixpkgs.nixlore.dev>
In-Reply-To: <101792.patch.5f8a741abfde@nixpkgs.nixlore.dev>
References: <101792@nixpkgs.nixlore.dev> <101792.patch.5f8a741abfde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101792#discussion_r512934824
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -143,6 +143,7 @@ in stdenv.mkDerivation {
>      "-Dsetfont-path=${kbd}/bin/setfont"
>      "-Dtty-gid=3" # tty in NixOS has gid 3
>      "-Ddebug-shell=${bashInteractive}/bin/bash"
> +    "-Dglib=${stdenv.lib.boolToString (glib != null)}"

What is the point in using `stdenv.lib` vs just `lib` here? There shouldn't be a difference at all and the latter is less code ;)
