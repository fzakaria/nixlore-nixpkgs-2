From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regreet: run through dbus
Date: Fri, 24 Mar 2023 15:53:59 +0000
Message-ID: <222826.rc1147774757@nixpkgs.nixlore.dev>
In-Reply-To: <222826.patch.9a63b0df9f77@nixpkgs.nixlore.dev>
References: <222826@nixpkgs.nixlore.dev> <222826.patch.9a63b0df9f77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222826#discussion_r1147774757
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

are we certain that dbus-run-session is in the PATH?
