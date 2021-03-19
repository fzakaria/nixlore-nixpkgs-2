From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portfolio-filemanager: init at 0.9.10
Date: Fri, 19 Mar 2021 21:28:15 +0000
Message-ID: <116259.c803143811@nixpkgs.nixlore.dev>
In-Reply-To: <116259@nixpkgs.nixlore.dev>
References: <116259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116259#issuecomment-803143811
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use `buildPythonApplication` and `python3Packages` instead of `python3.pkgs.` like here https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/misc/flashfocus/default.nix

doesn't start on my pinephone but starts on my nixos pc
```
Traceback (most recent call last):
  File "/nix/store/f9bh9pwgdnpvxyddknhjkh4gsin9yps6-portfolio-0.9.10/lib/python3.8/site-packages/portfolio/main.py", line 61, in do_activate
    win = PortfolioWindow(application=self)
  File "/nix/store/f9bh9pwgdnpvxyddknhjkh4gsin9yps6-portfolio-0.9.10/lib/python3.8/site-packages/portfolio/window.py",line 120, in __init__
    self._setup()
  File "/nix/store/f9bh9pwgdnpvxyddknhjkh4gsin9yps6-portfolio-0.9.10/lib/python3.8/site-packages/portfolio/window.py",line 189, in _setup
    places = PortfolioPlaces()
  File "/nix/store/f9bh9pwgdnpvxyddknhjkh4gsin9yps6-portfolio-0.9.10/lib/python3.8/site-packages/portfolio/places.py",line 56, in __init__
    self._setup()
  File "/nix/store/f9bh9pwgdnpvxyddknhjkh4gsin9yps6-portfolio-0.9.10/lib/python3.8/site-packages/portfolio/places.py",line 102, in _setup
    os.path.basename(self.XDG_DOWNLOAD),
  File "/nix/store/jhac19hl1qq3qgrna4y06v1kyngszlvb-python3-3.8.8/lib/python3.8/posixpath.py", line 142, in basename
    p = os.fspath(p)
TypeError: expected str, bytes or os.PathLike object, not NoneType
```
https://github.com/tchx84/Portfolio/blob/4174bfa1f827d6162b14a7977ef46c9a5f96fbea/src/places.py#L39

i already have` programs.dconf.enable = true;` in my config
