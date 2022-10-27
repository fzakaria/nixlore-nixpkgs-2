From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: fix withMediaPlayer propagatedBuildInputs
Date: Thu, 27 Oct 2022 18:21:05 +0000
Message-ID: <197442.rc1007218614@nixpkgs.nixlore.dev>
In-Reply-To: <197442.patch.e4d63ba6ef20@nixpkgs.nixlore.dev>
References: <197442@nixpkgs.nixlore.dev> <197442.patch.e4d63ba6ef20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197442#discussion_r1007218614
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
> @@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
>    propagatedBuildInputs = lib.optionals withMediaPlayer [
>      glib
>      playerctl
> -    python38Packages.pygobject3
> +    python3Packages.pygobject3

```suggestion
    python3.pkgs.pygobject3
```
