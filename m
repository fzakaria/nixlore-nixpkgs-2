From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] GNOME polishing from Q.A findings
Date: Sat, 24 Oct 2020 00:52:22 +0000
Message-ID: <101516.rc511218121@nixpkgs.nixlore.dev>
In-Reply-To: <101516.rc511215763@nixpkgs.nixlore.dev>
References: <101516@nixpkgs.nixlore.dev> <101516.rc511215763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101516#discussion_r511218121
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/flatpak.nix b/nixos/modules/services/desktops/flatpak.nix
> @@ -15,6 +15,17 @@ in {
>    options = {
>      services.flatpak = {
>        enable = mkEnableOption "flatpak";
> +
> +      guiPackages = mkOption {
> +        type = types.listOf types.package;

Sounds good to make it internal, but I'm not sure why we should drop it if there's Nix PackageKit support
