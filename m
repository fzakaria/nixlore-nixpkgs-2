From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Imagemagick default system font
Date: Sat, 12 Mar 2022 19:34:38 +0000
Message-ID: <153884.c1065949506@nixpkgs.nixlore.dev>
In-Reply-To: <153884@nixpkgs.nixlore.dev>
References: <153884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153884#issuecomment-1065949506
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my solution
```
font=$(nix-build '<nixos>' -A liberation_ttf)/share/fonts/truetype/LiberationSans-Regular.ttf
mogrify -font $font -pointsize 50 -fill white -draw 'text 100,100'$COLOR /tmp/tmpcolor.png
```
