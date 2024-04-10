From: "TheDelus" <TheDelus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Appimage-run: Browser redirect for login not working
Date: Wed, 10 Apr 2024 14:19:36 +0000
Message-ID: <256864.c2047684106@nixpkgs.nixlore.dev>
In-Reply-To: <256864@nixpkgs.nixlore.dev>
References: <256864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256864#issuecomment-2047684106
X-GitHub-Login: TheDelus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zaesur @wueestry This is working for me:

```nix
{ appimageTools }:
appimageTools.wrapType2 {
  name = "omniverse-launcher";
  src = ./omniverse-launcher-linux.AppImage;
  extraInstallCommands = ''
      mkdir -p $out/share/applications
      echo "[Desktop Entry]
Exec=omniverse-launcher  %u
Terminal=false
Type=Application
Name=omniverse-launcher
MimeType=x-scheme-handler/omniverse-launcher" > $out/share/applications/omniverse-launcher.desktop
  '';
}
```
