From: "ardishko" <ardishko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: init at 1.5.4
Date: Mon, 13 Nov 2023 19:30:41 +0000
Message-ID: <251795.c1808891255@nixpkgs.nixlore.dev>
In-Reply-To: <251795@nixpkgs.nixlore.dev>
References: <251795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251795#issuecomment-1808891255
X-GitHub-Login: ardishko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Yes, I'm playing right now, in fact.
> > my exprs for Vinegar
> > `vinegar.nix` (copied from this PR):
> > ```nix
> > { pkgs
> > , lib
> > , buildGoModule
> > , fetchFromGitHub ? pkgs.fetchFromGitHub
> > , wine
> > , symlinkJoin
> > , makeWrapper
> > , pkg-config
> > , libGL
> > , libxkbcommon
> > , xorg
> > }: let
> > 	version = "1.5.4";
> > 	unwrapped = buildGoModule rec {
> > 		pname = "vinegar";
> > 		inherit version;
> > 		src = fetchFromGitHub {
> > 			owner = "vinegarhq";
> > 			repo = "vinegar";
> > 			rev = "v${version}";
> > 			hash = "sha256-6fQZ+NCJq7mMEGKubTIiffC2+05FUmM58Qb+6PMsoC8=";
> > 		};
> > 		vendorHash = "sha256-EO7G2WD00wVErO72pag9qIxmLeBGV9orY98piGuh8Ac=";
> > 		makeFlags = [
> > 			"PREFIX=$(out)"
> > 			"VERSION=${version}"
> > 		];
> > 		buildPhase = ''
> > 			runHook preBuild
> > 			make $makeFlags
> > 			runHook postBuild
> > 		'';
> > 		installPhase = ''
> > 			runHook preInstall
> > 			make install $makeFlags
> > 			runHook postInstall
> > 		'';
> > 		nativeBuildInputs = [ pkg-config ];
> > 		buildInputs = [ libGL libxkbcommon xorg.libX11 xorg.libXcursor xorg.libXfixes ];
> > 	};
> > in symlinkJoin {
> > 	name = "vinegar";
> > 	paths = [ unwrapped ];
> > 	buildInputs = [ makeWrapper ];
> > 	meta = with lib; {
> > 		description = "An open-source, minimal, configurable, fast bootstrapper for running Roblox on Linux";
> > 		homepage = "https://github.com/vinegarhq/vinegar";
> > 		changelog = "https://github.com/vinegarhq/vinegar/releases/tag/v${version}";
> > 		mainProgram = "vinegar";
> > 		license = licenses.gpl3Only;
> > 		maintainers = with maintainers; [ ];
> > 	};
> > 	postBuild = ''
> > 		wrapProgram $out/bin/vinegar \
> > 			--prefix PATH : ${lib.makeBinPath [ wine ]}
> > 	'';
> > }
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > `default.nix`:
> > ```nix
> > { pkgs ? import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/5a9c737c587d2c34d63c5b3cb53c6ab0705bdf4f.tar.gz") {}
> > }: pkgs.callPackage ./vinegar.nix {
> > 	wine = pkgs.wineWowPackages.staging.overrideDerivation (oldAttrs: {
> > 		patches = (oldAttrs.patches or []) ++ [
> > 			(pkgs.fetchpatch {
> > 				url = "https://raw.githubusercontent.com/flathub/io.github.vinegarhq.Vinegar/4f2d744c80477e54426299aa171c1f0ea8282d27/patches/wine/segregrevert.patch";
> > 				hash = "sha256-GTOBKnvk3JUuoykvQlOYDLt/ohCeqJfugnQnn7ay5+w=";
> > 			})
> > 		];
> > 	});
> > }
> > ```
> 
> This works fine for me, but I'm not getting any audio output. I'm using pipewire with pulseaudio and alsa support 

LGTM, I tried to package in the quoted post and it works exactly like it should like the flatpak. Only thing it would need is a newer version which I will test in a moment. My audio is fine so this might be an issue with the particular person using it. Should be fine to merge.
