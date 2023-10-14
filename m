From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox fails to load cursors on Wayland
Date: Sat, 14 Oct 2023 15:02:02 +0000
Message-ID: <207339.c1762960908@nixpkgs.nixlore.dev>
In-Reply-To: <207339@nixpkgs.nixlore.dev>
References: <207339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207339#issuecomment-1762960908
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into the [home-manager module](https://github.com/nix-community/home-manager/blob/master/modules/config/home-cursor.nix) and it has all these compatibility options in mind.

This should set the correct cursor in all use cases:

```
    home-manager.users.username.home.pointerCursor = {
          gtk.enable = true;
          x11.enable = true;
          package = pkgs.bibata-cursors;
          name = "Bibata-Modern-Amber";
          size = 28;
        };
```

It solved all cursor issues for me (i had 2 distinct ones - mozilla and wayland desktop).
