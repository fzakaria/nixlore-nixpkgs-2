From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: remove bundled plugins and themes
Date: Sun, 15 Jan 2023 12:50:36 +0000
Message-ID: <210873.c1383142826@nixpkgs.nixlore.dev>
In-Reply-To: <210873@nixpkgs.nixlore.dev>
References: <210873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210873#issuecomment-1383142826
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yep, missed that one; converted it over to a draft; my local testing involves a bodge, thus it was occluded:
```nix
themes = builtins.map (pkg: pkg.overrideAttrs (_: {name = pkg.wpName;})) [pkgs.wordpressPackages.themes.twentytwentythree];
```
