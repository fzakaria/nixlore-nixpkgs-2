From: "tyrion" <tyrion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: Auto-update: 82 new, 111 updated, 4 removed
Date: Thu, 11 Nov 2021 22:02:00 +0000
Message-ID: <135066.c966656644@nixpkgs.nixlore.dev>
In-Reply-To: <135066@nixpkgs.nixlore.dev>
References: <135066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135066#issuecomment-966656644
X-GitHub-Login: tyrion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@piegamesde thanks for the quick reply. I am not sure I have the required knowledge to backport this. What would be your suggestions to get one or two extensions to work? Upgrade the whole system to unstable?

Anyway, I tried to install the correct extension by putting this (I didn't find an other way to access `buildShellExtension`)
 into the systemPackages:

```nix
((callPackage (modulesPath + "../../../pkgs/desktops/gnome/extensions") { }).buildShellExtension {
      "uuid" = "material-shell@papyelgringo";
      "name" = "Material Shell";
      "pname" = "material-shell";
      "description" = "..";
      "link" = "https://extensions.gnome.org/extension/3357/material-shell/";
      "version" = "17";
      "sha256" = "19zniqwksrfxcdw2byqhi8px0bzb28qljzzl0wl2cb8jnm517g6b";
      "metadata" = "..";
    })
```

I can see the extension, but when I turn it on, the gnome session crashes. So I am not sure if this is not the correct way to package/install it, or if there is some other problem.
