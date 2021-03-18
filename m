From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: symlink uppercase executable names to lowercase in postFixup
Date: Thu, 18 Mar 2021 23:14:42 +0000
Message-ID: <116783.rc597303381@nixpkgs.nixlore.dev>
In-Reply-To: <116783.rc597289196@nixpkgs.nixlore.dev>
References: <116783@nixpkgs.nixlore.dev> <116783.rc597289196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116783#discussion_r597303381
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/freecad/default.nix b/pkgs/applications/graphics/freecad/default.nix
> @@ -130,6 +130,8 @@ mkDerivation rec {
>  
>    postFixup = ''
>      mv $out/share/doc $out
> +    ln -s $out/bin/FreeCAD $out/bin/freecad
> +    ln -s $out/bin/FreeCADCmd $out/bin/freecadcmd

Symlink is the good thing to do here.
After all, if someone wrote a script expecting the original name, it will not break.
