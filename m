From: "JanotLeLapin" <JanotLeLapin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord renders a black window on Wayland
Date: Wed, 09 Aug 2023 10:50:22 +0000
Message-ID: <159267.c1671098221@nixpkgs.nixlore.dev>
In-Reply-To: <159267@nixpkgs.nixlore.dev>
References: <159267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159267#issuecomment-1671098221
X-GitHub-Login: JanotLeLapin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I solved it by downloading the icon locally and adding `icon = ./discord.png`

You can also directly reference the icon from your GTK icon theme, here's how I did it using [Tela circle](https://github.com/vinceliuice/Tela-circle-icon-theme):

```nix
packages = [
  tela-circle-icon-theme
  (pkgs.makeDesktopItem {
    name = "discord";
    exec = "${pkgs.discord}/bin/discord --use-gl=desktop";
    desktopName = "Discord";
    icon = "${pkgs.tela-circle-icon-theme}/share/icons/Tela-circle/scalable/apps/discord.svg";
  })
];
```

This setup is probably better as you won't need to manually download the icon so this will make your system reproducible. The location of the icon file might differ depending on your icon theme though.
