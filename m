From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-contrib: switch source to new separate repo
Date: Wed, 09 Aug 2023 20:12:02 +0000
Message-ID: <247578.rc1289143387@nixpkgs.nixlore.dev>
In-Reply-To: <247578.rc1289006201@nixpkgs.nixlore.dev>
References: <247578@nixpkgs.nixlore.dev> <247578.rc1289006201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247578#discussion_r1289143387
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/contrib.nix b/pkgs/applications/window-managers/sway/contrib.nix
> @@ -81,12 +88,17 @@ inactive-windows-transparency = python3Packages.buildPythonApplication rec {
>    propagatedBuildInputs = [ python3Packages.i3ipc ];
>  
>    installPhase = ''
> -    install -Dm 0755 $src/contrib/${lname}.py $out/bin/${lname}.py
> +    install -Dm 0755 $src/${lname}.py $out/bin/${lname}.py
>    '';
>  
> -  meta = sway-unwrapped.meta // {

fair point, i did so
and i've set `meta.mainProgram` for the `inactive-windows-transparency.py`
(or is it preferred to remove the `.py` in this case?)
