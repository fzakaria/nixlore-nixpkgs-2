From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Iosevka: missing webfonts
Date: Sat, 06 Aug 2022 15:33:10 +0000
Message-ID: <182465.c1207234828@nixpkgs.nixlore.dev>
In-Reply-To: <182465@nixpkgs.nixlore.dev>
References: <182465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182465#issuecomment-1207234828
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I would prefer to see `ttf-iosevka` and `woff2-iosevka` (but for all fonts). From the OS perspective, webfonts are not ideal or useful. And on the web, due to size, you should probably *only* serve up `*.woff2` files (as of writing)--all other formats are too large to ethically serve to users (i.e. `*.ttf`, `*.otf`, `*.woff`). As such, I don't know that there's a use case I as a user would want both traditional and web formats together.

If it helps, I've been using a function like

```nix
mkWOFF2From = { name, pkg, ext }: pkgs.stdenvNoCC.mkDerivation {
	name = "${name}-woff2";
	nativeBuildInputs = [ pkgs.fontforge pkg ];
	dontInstall = true;
	unpackPhase = ''
		WOFF2_DIR="$out/share/fonts/woff2/"
		mkdir -p "$WOFF2_DIR"
		for file in ${pkg}/share/fonts/truetype/*.${ext}; do
			NAME="$(basename $file .${ext})"
			fontforge --lang=ff \
				-c 'Open($1); Generate($2);' \
				"$file" \
				"$WOFF2_DIR/$NAME.woff2"
		done
	'';
};

```
