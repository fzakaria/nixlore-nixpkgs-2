From: "Prism019" <Prism019@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK3 and GTK4 applications fail to display Noto CJK fonts.
Date: Sun, 04 Dec 2022 02:47:11 +0000
Message-ID: <204181.c1336306932@nixpkgs.nixlore.dev>
In-Reply-To: <204181@nixpkgs.nixlore.dev>
References: <204181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204181#issuecomment-1336306932
X-GitHub-Login: Prism019
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `fonts` section of my system configuration:

```
  fonts = {
    fonts = with pkgs; [ noto-fonts noto-fonts-cjk-sans twemoji-color-font ];

    fontconfig.defaultFonts = {

      monospace = [ "Noto Sans Mono CJK JP" ];

      sansSerif = [ "Noto Sans CJK JP" ];

    };

    fontDir.enable = true;
  };
```
Everything has worked fine in the past before upgrading to 22.11.
Also, Qt applications render fine, as well as web browsers such as Firefox and Chromium.
