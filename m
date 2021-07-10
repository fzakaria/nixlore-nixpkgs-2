From: "Hentioe" <Hentioe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Telegram client (tdesktop) shows most text in monospace
Date: Sat, 10 Jul 2021 10:41:52 +0000
Message-ID: <129733.c877615930@nixpkgs.nixlore.dev>
In-Reply-To: <129733@nixpkgs.nixlore.dev>
References: <129733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129733#issuecomment-877615930
X-GitHub-Login: Hentioe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered a similar problem. After some checks, I found that the default fonts did not take effect. I don’t know if the upgrade of fontconfig can fix this?

My font configuration:

```nix
fonts = {
  enableDefaultFonts = true;
  fonts = with pkgs; [
    noto-fonts
    noto-fonts-cjk
    noto-fonts-extra
    noto-fonts-emoji
    noto-fonts-emoji-blob-bin
  ];

  fontconfig = {
    defaultFonts = {
      serif = [ "Noto Serif" ];
      sansSerif = [ "Noto Sans CJK SC"];
      monospace = [ "Noto Sans Mono CJK SC" ];
    };
  };
};
```

The results of the `fc-match` command:

```zsh
➜  ~ fc-match monospace 
Hack-Regular.ttf: "Hack" "Regular" # Should be 'Noto Sans Mono CJK SC'
➜  ~ fc-match system-ui 
NotoSansCJK.ttc: "Noto Sans CJK JP" "Regular" # Should be 'Noto Sans CJK SC'
➜  ~ fc-match serif   
NotoSerif-Regular.ttf: "Noto Serif" "Regular"
➜  ~ fc-match sans-serif
NotoSans-Regular.ttf: "Noto Sans" "Regular" # Should be 'Noto Sans CJK SC'
```

The version of the `fontconfig` package:

```zsh
➜  ~ nix-store -q --references /var/run/current-system/sw | cut -d'-' -f2- | grep fontconfig
fontconfig-2.13.93-bin
```

This will cause my Telegram client to use the Japanese variant when displaying Chinese text. A few days before the system upgrade, my fonts were all normal.
