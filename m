From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: inject xdg-open into wrappers as $PATH suffix
Date: Fri, 19 Aug 2022 00:16:50 +0000
Message-ID: <181171.rc949697131@nixpkgs.nixlore.dev>
In-Reply-To: <181171@nixpkgs.nixlore.dev>
References: <181171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181171#discussion_r949697131
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/alacritty/default.nix b/pkgs/applications/terminal-emulators/alacritty/default.nix
> @@ -112,6 +107,9 @@ rustPlatform.buildRustPackage rec {
>        patchelf --set-rpath "${lib.makeLibraryPath rpathLibs}" $out/bin/alacritty
>      ''
>    ) + ''
> +    for prog in $out/bin/*; do
> +      wrapProgram $prog --suffix PATH : "${lib.makeBinPath [ xdg-utils ]}"
> +    done

I think it might be better to be explicit and just add this for `$out/bin/alacritty`
