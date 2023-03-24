From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regreet: run through dbus
Date: Fri, 24 Mar 2023 16:06:52 +0000
Message-ID: <222826.rc1147788991@nixpkgs.nixlore.dev>
In-Reply-To: <222826.rc1147774757@nixpkgs.nixlore.dev>
References: <222826@nixpkgs.nixlore.dev> <222826.rc1147774757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222826#discussion_r1147788991
X-GitHub-Login: fufexan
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

I'm pretty sure it comes with dbus, and that's enabled by default.
Though I'm not sure if it's equivalent to this command in my config https://github.com/fufexan/dotfiles/blob/main/modules/greetd.nix#L12.

@Peter015 do you have any info on this?
