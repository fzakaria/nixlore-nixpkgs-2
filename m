From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-one-mono: init at 1.2.0
Date: Fri, 19 May 2023 16:29:32 +0000
Message-ID: <232467.c1554823168@nixpkgs.nixlore.dev>
In-Reply-To: <232467@nixpkgs.nixlore.dev>
References: <232467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232467#issuecomment-1554823168
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do see all opentype fonts when I run `fc-cache -f -v && fc-list | grep opentype | grep intel`.

The output looks fine to me:
```console
# fc-list IntelOne\ Mono                               
/nix/store/829kkzhcap4bgkfql23n351q19zakvdl-intel-one-mono-1.2.0/share/fonts/opentype/intelone-mono-font-family-italic.otf: IntelOne Mono:style=Italic
/nix/store/829kkzhcap4bgkfql23n351q19zakvdl-intel-one-mono-1.2.0/share/fonts/opentype/intelone-mono-font-family-lightitalic.otf: IntelOne Mono,IntelOne Mono Light:style=Light Italic,Italic
/nix/store/829kkzhcap4bgkfql23n351q19zakvdl-intel-one-mono-1.2.0/share/fonts/truetype/intelone-mono-font-family-mediumitalic.ttf: IntelOne Mono,IntelOne Mono Medium:style=Medium Italic,Italic
/nix/store/829kkzhcap4bgkfql23n351q19zakvdl-intel-one-mono-1.2.0/share/fonts/truetype/intelone-mono-font-family-bolditalic.ttf: IntelOne Mono,IntelOne Mono Bold:style=Bold Italic,Italic
/nix/store/829kkzhcap4bgkfql23n351q19zakvdl-intel-one-mono-1.2.0/share/fonts/truetype/intelone-mono-font-family-regular.ttf: IntelOne Mono:style=Regular
/nix/store/829kkzhcap4bgkfql23n351q19zakvdl-intel-one-mono-1.2.0/share/fonts/opentype/intelone-mono-font-family-mediumitalic.otf: IntelOne Mono,IntelOne Mono Medium:style=Medium Italic,Italic
/nix/store/829kkzhcap4bgkfql23n351q19zakvdl-intel-one-mono-1.2.0/share/fonts/truetype/intelone-mono-font-family-bold.ttf: IntelOne Mono,IntelOne Mono Bold:style=Bold,Regular
/nix/store/829kkzhcap4bgkfql23n351q19zakvdl-intel-one-mono-1.2.0/share/fonts/truetype/intelone-mono-font-family-italic.ttf: IntelOne Mono:style=Italic
/nix/store/829kkzhcap4bgkfql23n351q19zakvdl-intel-one-mono-1.2.0/share/fonts/opentype/intelone-mono-font-family-light.otf: IntelOne Mono,IntelOne Mono Light:style=Light,Regular
/nix/store/829kkzhcap4bgkfql23n351q19zakvdl-intel-one-mono-1.2.0/share/fonts/opentype/intelone-mono-font-family-regular.otf: IntelOne Mono:style=Regular
/nix/store/829kkzhcap4bgkfql23n351q19zakvdl-intel-one-mono-1.2.0/share/fonts/opentype/intelone-mono-font-family-medium.otf: IntelOne Mono,IntelOne Mono Medium:style=Medium,Regular
/nix/store/829kkzhcap4bgkfql23n351q19zakvdl-intel-one-mono-1.2.0/share/fonts/opentype/intelone-mono-font-family-bolditalic.otf: IntelOne Mono,IntelOne Mono Bold:style=Bold Italic,Italic
/nix/store/829kkzhcap4bgkfql23n351q19zakvdl-intel-one-mono-1.2.0/share/fonts/truetype/intelone-mono-font-family-light.ttf: IntelOne Mono,IntelOne Mono Light:style=Light,Regular
/nix/store/829kkzhcap4bgkfql23n351q19zakvdl-intel-one-mono-1.2.0/share/fonts/truetype/intelone-mono-font-family-lightitalic.ttf: IntelOne Mono,IntelOne Mono Light:style=Light Italic,Italic
/nix/store/829kkzhcap4bgkfql23n351q19zakvdl-intel-one-mono-1.2.0/share/fonts/truetype/intelone-mono-font-family-medium.ttf: IntelOne Mono,IntelOne Mono Medium:style=Medium,Regular
/nix/store/829kkzhcap4bgkfql23n351q19zakvdl-intel-one-mono-1.2.0/share/fonts/opentype/intelone-mono-font-family-bold.otf: IntelOne Mono,IntelOne Mono Bold:style=Bold,Regular
```

> I don't like that the unpackPhase unpacks the contents of $srcs two times.

Well, there are 2 archives now, so it has to unpack them both. It only unpacks each archive once, though.

The alternative would be using `fetchFromGitHub` since the 1.2.0 tag contains both `otf` & `ttf` folders with all the font files: https://github.com/intel/intel-one-mono/tree/V1.2.0/fonts
