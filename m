From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: 4.4.2 -> 4.4.3
Date: Mon, 09 Oct 2023 10:36:55 +0000
Message-ID: <259899.rc1350133043@nixpkgs.nixlore.dev>
In-Reply-To: <259899.rc1349843490@nixpkgs.nixlore.dev>
References: <259899@nixpkgs.nixlore.dev> <259899.rc1349843490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259899#discussion_r1350133043
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webcord/default.nix b/pkgs/applications/networking/instant-messengers/webcord/default.nix
> @@ -56,36 +53,34 @@ buildNpmPackage rec {
>      install -Dm644 sources/assets/icons/app.png $out/share/icons/hicolor/256x256/apps/webcord.png
>  
>      # Add xdg-utils to path via suffix, per PR #181171
> -    makeWrapper '${electron_25}/bin/electron' $out/bin/webcord \
> -      --prefix LD_LIBRARY_PATH : ${libPath}:$out/opt/webcord \
> +    makeWrapper '${lib.getExe electron_25}' $out/bin/webcord \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libpulseaudio pipewire ]}:$out/opt/webcord \

Yeah was trying to make it consistent with the bin path
