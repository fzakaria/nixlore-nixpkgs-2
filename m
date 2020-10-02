From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc: change name for library only version
Date: Fri, 02 Oct 2020 04:21:14 +0000
Message-ID: <99346.rc498613121@nixpkgs.nixlore.dev>
In-Reply-To: <99346.patch.1e4568dde9f9@nixpkgs.nixlore.dev>
References: <99346@nixpkgs.nixlore.dev> <99346.patch.1e4568dde9f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99346#discussion_r498613121
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
> @@ -24,7 +24,7 @@ with stdenv.lib;
>  assert (withQt5 -> qtbase != null && qtsvg != null && qtx11extras != null && wrapQtAppsHook != null);
>  
>  stdenv.mkDerivation rec {
> -  pname = "vlc";
> +  pname = "${optionalString onlyLibVLC "lib"}vlc";

won't this break the download below since it uses `pname` for the archive?
