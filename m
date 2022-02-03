From: "selene57" <selene57@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] levuaska-gtk-theme: init at 1.0
Date: Thu, 03 Feb 2022 05:12:49 +0000
Message-ID: <157654.rc798216880@nixpkgs.nixlore.dev>
In-Reply-To: <157654.rc797581103@nixpkgs.nixlore.dev>
References: <157654@nixpkgs.nixlore.dev> <157654.rc797581103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157654#discussion_r798216880
X-GitHub-Login: selene57
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/levuaska-gtk-theme/default.nix b/pkgs/data/themes/levuaska-gtk-theme/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, stdenv, fetchFromGitHub, autoreconfHook, gtk_engines }:
> +
> +stdenv.mkDerivation {
> +  version = "2021-1-31";
> +  pname = "levuaska-gtk-theme";
> +
> +  src = fetchFromGitHub {
> +    owner = "selene57";

The owner is correct. The theme comes from saimoomedit's dotfiles under their .themes folder. However, none of the required scripts or other files to actually allow for a package install are in the repo. With permission from that user (and implicit permission from the licensing of the gtk theme he based them on), I created a repo and added the necessary auxiliary files to allow automake to work. As I'm the owner of the repo, I have to be listed for that parameter. I have made sure to specify both in that repo and in the default.nix file for the package that saimoomedits is the actual owner/creator of the underlying theme though.

I hope that clears it up?
