From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: add wayland runtime dependency
Date: Mon, 30 Jan 2023 23:53:04 +0000
Message-ID: <213515.rc1091285426@nixpkgs.nixlore.dev>
In-Reply-To: <213515.rc1090306724@nixpkgs.nixlore.dev>
References: <213515@nixpkgs.nixlore.dev> <213515.rc1090306724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213515#discussion_r1091285426
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mullvad-vpn/default.nix b/pkgs/applications/networking/mullvad-vpn/default.nix
> @@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
>  
>    unpackPhase = "dpkg-deb -x $src .";
>  
> -  runtimeDependencies = [ (lib.getLib systemd) libnotify libappindicator ];
> +  runtimeDependencies = [ (lib.getLib systemd) libnotify libappindicator wayland ];

`runtimeDependencies` is the correct way to handle a case where the lib is not listed in the elf file, but is `dlopen`ned after link/loading sometime.
