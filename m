From: "Lucy-Nya" <Lucy-Nya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak can't access system fonts and icons
Date: Fri, 10 Jun 2022 14:04:51 +0000
Message-ID: <119433.c1152398544@nixpkgs.nixlore.dev>
In-Reply-To: <119433@nixpkgs.nixlore.dev>
References: <119433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119433#issuecomment-1152398544
X-GitHub-Login: Lucy-Nya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My solution: `fonts.fontDir.enable = true;` `ln -s /run/current-system/sw/share/X11/fonts ~/.local/share/fonts` `flatpak install flatseal` then enable the `All system files` option for your application in flatseal.

I highly advise against doing that since that would defeat the purpose of using flatpak,
A safer way of dealing with this issue is to download (or copy) the fonts you want your apps to use into either ~/.fonts or ~/.local/share/fonts and giving flatpak apps access to the location u choose via flatseal

the same can be done with the cursor, again just download the theme u use, place it into ~/.icons or ~/.local/share/icons and giving the apps access to that

in both cases you can either to that on a per-app basis or just add access to those folders in the global section
