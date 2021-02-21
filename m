From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plymouth: Add label plugin and a font to the initrd
Date: Sun, 21 Feb 2021 18:51:21 +0000
Message-ID: <99011.c782906283@nixpkgs.nixlore.dev>
In-Reply-To: <99011@nixpkgs.nixlore.dev>
References: <99011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99011#issuecomment-782906283
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I added an option for the font file.

It’s a little weird in that the *theme* actually decides which font to request from Fontconfig, and this option only affects which font file is made available to Fontconfig during boot to satisfy this request. During shutdown, the normal system Fontconfig configuration and fonts are used.

I set the default as DejaVu Sans because it has the privileged position of being our Fontconfig fallback font:

https://github.com/NixOS/nixpkgs/blob/9816b99e71c3504b0b4c1f8b2e004148460029d4/pkgs/development/libraries/fontconfig/default.nix#L87

If the user adds `noto-fonts` to `config.fonts.fonts`, they’ll actually get Noto Sans during shutdown because that’s what our default `breeze` theme specifies. Those users can configure `boot.plymouth.font = "${pkgs.noto-fonts}/share/fonts/truetype/noto/NotoSans-Regular.ttf"` for a matching font during boot.
