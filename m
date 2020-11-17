From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cde-gtk-theme: add ability to override palette
Date: Tue, 17 Nov 2020 12:30:28 +0000
Message-ID: <103980.rc525117693@nixpkgs.nixlore.dev>
In-Reply-To: <103980.patch.c6c9632b1a27@nixpkgs.nixlore.dev>
References: <103980@nixpkgs.nixlore.dev> <103980.patch.c6c9632b1a27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103980#discussion_r525117693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/cdetheme/default.nix b/pkgs/data/themes/cdetheme/default.nix
> @@ -11,16 +15,26 @@ stdenv.mkDerivation rec {
> [...]
> -    patchShebangs $out/share/themes/cdetheme/scripts/switchtheme
> -    wrapPythonProgramsIn "$out/share/themes/cdetheme/scripts" "$out $pythonPath"
> +  buildPhase = ''
> +    export HOME=`pwd`
> +    cd cdetheme/scripts
> +    substituteInPlace switchtheme \
> +      --replace "Globals.themesrcdir=Globals.themedir" "Globals.themesrcdir='$HOME/cdetheme'" \
> +      --replace "Globals.themedir=os.path.join(userhome,'.themes','cdetheme')" "Globals.themedir='$out/share/themes/cdetheme'" \

I am not sure here but shouldn't $out be evaluated here?
