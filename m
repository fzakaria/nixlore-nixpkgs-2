From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam client Asian fonts issue
Date: Sun, 03 Jul 2022 14:50:23 +0000
Message-ID: <178121.c1173105212@nixpkgs.nixlore.dev>
In-Reply-To: <178121@nixpkgs.nixlore.dev>
References: <178121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178121#issuecomment-1173105212
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that Arch's wiki contains some useful information on that (https://wiki.archlinux.org/title/steam#Asian_Font_Problems_with_Flatpak).

Thanks, @Patryk27. After a bit of testing, I realized steam client need `wqy_zenhei` font to display Asian characters. Adding `wqy_zenhei` to font.font would resolve this. Maybe we could include that as a config option for programs.steam.

Another thing I'm not so sure is about the font-config. My font configuration originally has some default config setting like:
 `fontconfig.defaultFonts.sansSerif = [ "Noto Sans CJK SC" ];`
 
With that setting enabled, even adding `wqy_zenhei` to font.font, Steam client still won't able to display Asian fonts. I have to disable the defaultFonts config to make Steam happy. I'd expect if `Noto Sans CJK` not fount, it'd fall back to  `wqy_zenhei` installed in the system this case. Maybe I misunderstood the purpose of defaultFonts config.

My previous full font config:
```
  fonts = {
    fonts = with pkgs; [
      noto-fonts
      noto-fonts-cjk
      noto-fonts-emoji
      source-code-pro
      source-han-mono
      source-han-sans
      source-han-serif
    ];

    fontDir.enable = true;
    fontconfig.enable = true;

    enableDefaultFonts = true;
    fontconfig.defaultFonts = {
      emoji = [ "Noto Color Emoji" ];
      monospace = [ "Source Han Mono" ];
      sansSerif = [ "Noto Sans CJK SC" ];
      serif = [ "Source Han Serif" ];
    };
```

Below one makes steam happy (without defaultFonts):
```
  fonts = {
    fonts = with pkgs; [
      noto-fonts
      noto-fonts-cjk
      noto-fonts-emoji
      source-code-pro
      source-han-mono
      source-han-sans
      source-han-serif
      wqy_zenhei
    ];

    fontDir.enable = true;
    fontconfig.enable = true;
```
