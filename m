From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord renders a black window on Wayland
Date: Sat, 12 Feb 2022 18:25:37 +0000
Message-ID: <159267.c1037372237@nixpkgs.nixlore.dev>
In-Reply-To: <159267@nixpkgs.nixlore.dev>
References: <159267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159267#issuecomment-1037372237
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone who just wants it to work, here's a workaround you can put in your environment.systemPackages:

```nix
    # Work around #159267
    (pkgs.writeShellApplication {
      name = "discord";
      text = "${pkgs.discord}/bin/discord --use-gl=desktop";
    })
    (pkgs.makeDesktopItem {
      name = "discord";
      exec = "discord";
      desktopName = "Discord";
    })
```

Remove any existing 'discord' entry, of course.
