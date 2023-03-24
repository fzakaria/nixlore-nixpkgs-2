From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regreet: run through dbus
Date: Fri, 24 Mar 2023 18:24:01 +0000
Message-ID: <222826.rc1147927237@nixpkgs.nixlore.dev>
In-Reply-To: <222826.rc1147774757@nixpkgs.nixlore.dev>
References: <222826@nixpkgs.nixlore.dev> <222826.rc1147774757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222826#discussion_r1147927237
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
> @@ -50,7 +50,7 @@ in
>    config = lib.mkIf cfg.enable {
>      services.greetd = {
>        enable = lib.mkDefault true;
> -      settings.default_session.command = lib.mkDefault "${lib.getExe pkgs.cage} -s -- ${lib.getExe cfg.package}";
> +      settings.default_session.command = lib.mkDefault "dbus-run-session ${lib.getExe pkgs.cage} -s -- ${lib.getExe cfg.package}";

> According to the Arch wiki, "dbus is pulled and installed as a dependency of systemd and user session bus is started automatically for each user" (https://wiki.archlinux.org/title/D-Bus). Since NixOS is a systemd distro, I believe it is safe to assume that dbus is in the users path. On non-systemd distributions that is not necessarily the case however.

I mean, yes; but it's possible this path does not enjoy the user `$PATH`, just checking.
If you test the change it seems to work, I am fine though.
