From: "blinry" <blinry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape missing icons
Date: Fri, 22 Dec 2023 11:27:20 +0000
Message-ID: <228730.c1867574812@nixpkgs.nixlore.dev>
In-Reply-To: <228730@nixpkgs.nixlore.dev>
References: <228730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228730#issuecomment-1867574812
X-GitHub-Login: blinry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same problem with Inkscape installed via Home Manger on Arch Linux, and for me, the problem was that I didn't have `~/.nix-profile/share` in the *exported* variable `XDG_DATA_DIRS`, so GTK couldn't find the icon themes installed there. An easy way to achieve that for me was this setting in my home.nix:

```nix
xdg = {
  enable = true;
  systemDirs = {
    data = [ "$HOME/.nix-profile/share" ];
  };
```

Hope this will be helpful for other people stumbling over this issue! :)
