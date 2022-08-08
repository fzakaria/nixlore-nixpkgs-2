From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Iosevka: missing webfonts
Date: Mon, 08 Aug 2022 07:35:19 +0000
Message-ID: <182465.c1207772187@nixpkgs.nixlore.dev>
In-Reply-To: <182465@nixpkgs.nixlore.dev>
References: <182465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182465#issuecomment-1207772187
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is there a need for a custom function? Since the build command of iosevka (linked above) can be customized to output any selection of the desired formats, I don't see why it would hurt to add the choice with a sensible default. 

Since we are passing parmaters with defaults [already here in the package](https://github.com/NixOS/nixpkgs/blob/c93e5ab157b45adbb6165bd85a9d8f67e49ff31d/pkgs/data/fonts/iosevka/default.nix#L32-L45) it seems like a simple solution to add a `outputFormats` option or simlilar that can be any of the formats described in the [iosevka customized build options](https://github.com/be5invis/Iosevka/blob/master/doc/custom-build.md#customized-build) (`contents`, `ttf`, `ttf-unhinted`, `webfont`, etc.) and using it [here](https://github.com/NixOS/nixpkgs/blob/c93e5ab157b45adbb6165bd85a9d8f67e49ff31d/pkgs/data/fonts/iosevka/default.nix#L103) instead of hard-coding `ttf`.
