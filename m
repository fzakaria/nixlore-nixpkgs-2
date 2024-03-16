From: "binarious" <binarious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: jaspersoft-studio
Date: Sat, 16 Mar 2024 11:37:23 +0000
Message-ID: <258807.c2001958737@nixpkgs.nixlore.dev>
In-Reply-To: <258807@nixpkgs.nixlore.dev>
References: <258807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258807#issuecomment-2001958737
X-GitHub-Login: binarious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was trying to package it, but https://community.jaspersoft.com/project/jaspersoft-studio/releases and also https://sourceforge.net/projects/jasperstudio are gone. The only way to download it is to create an account and download it via https://community.jaspersoft.com/files/file/41-jaspersoft-community-edition/?do=download it seems :thinking:.

--> https://community.jaspersoft.com/forums/topic/68147-updates-to-the-jaspersoft-community-edition-download/

Edit: My workaround for running it without being packaged:
- Manually download and extract JasperSoft Studio
- Create `enter-fhs.nix`:
```
with import <nixpkgs> { };

buildFHSUserEnv {
  name = "enter-fhs";
  targetPkgs = pkgs: with pkgs; [
    glib xorg.libXtst libsecret webkitgtk jdk freetype fontconfig xorg.libX11 xorg.libXrender zlib
  ];
  runScript = "bash";
}
```
- `$ nix-build enter-fhs.nix`
- `$ ./result/bin/enter-fhs`
- `$ path/to/downloaded/jaspersoft-studio/Jaspersoft\ Studio`
