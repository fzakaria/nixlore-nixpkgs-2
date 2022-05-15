From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts: 2020-01-23 -> unstable-2022-04-25 and other changes
Date: Sun, 15 May 2022 19:36:35 +0000
Message-ID: <170355.rc873214706@nixpkgs.nixlore.dev>
In-Reply-To: <170355.rc873165626@nixpkgs.nixlore.dev>
References: <170355@nixpkgs.nixlore.dev> <170355.rc873165626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170355#discussion_r873214706
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -11,32 +11,48 @@
> [...]
> -        local out_ttf=$out/share/fonts/truetype/noto
> -        install -m444 -Dt $out_ttf phaseIII_only/unhinted/ttf/*/*-${weights}.ttf
> -        install -m444 -Dt $out_ttf phaseIII_only/hinted/ttf/*/*-${weights}.ttf
> -        install -m444 -Dt $out_ttf unhinted/*/*-${weights}.ttf
> -        install -m444 -Dt $out_ttf hinted/*/*-${weights}.ttf
> +        fc-scan ./unhinted -f '"%{fullname[0]}","%{file}"\n' > scan.csv
> +        python $analyzeScan
> +        local out_ttf=$out/share/fonts/google-noto

Freetype scans all subdirectories regardless of name so the directory names are arbitrary. koreader [uses Freetype](https://github.com/koreader/crengine/blob/master/crengine/src/lvfntman.cpp#L5011) so should work fine. Certainly Fedora doesn't bother with the truetype directory anymore, see e.g. [Droid sans](https://koji.fedoraproject.org/koji/rpminfo?rpmID=30381402). Also it would be misleading in this case to call them "truetype" since they are a mixture of opentype (otf) and variable TTFs.

The more questionable aspect is whether koreader supports variable fonts. It seems to have the individual TTF file names names [hard-coded](https://github.com/koreader/koreader/blob/master/frontend/ui/font.lua#L39).  When I run koreader it crashes with the message ` frontend/ui/font.lua:353: attempt to index local 'face' (a nil value)`. This could be because it doesn't like the variable fonts I have installed.
