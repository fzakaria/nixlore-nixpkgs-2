From: "jasongodev" <jasongodev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak can't access system fonts and icons
Date: Sun, 25 Jun 2023 20:59:13 +0000
Message-ID: <119433.c1606259749@nixpkgs.nixlore.dev>
In-Reply-To: <119433@nixpkgs.nixlore.dev>
References: <119433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119433#issuecomment-1606259749
X-GitHub-Login: jasongodev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### **One possible solution to this issue is to remove x11 fonts.** 

This issue occurs mostly in Debian and openSUSE based distros with x11 fonts installed. Fedora and RHEL-based distros are usually not affected by default. Other distros may be affected if they have x11 fonts installed.

The issue happens due to the following:

1. When flatpak apps loads, it will prioritize the system fonts installed in the host.
2. If the font is not found in the system, it will look at the user font configuration and font files.
3. If the font is still not found in the user space, the aliases for fonts will kick in. As long as there is an equivalent family of the target font, it will use that font.

For example, in a Wikipedia webpage, the title of the topic uses 'Linux Libertine', 'Georgia', 'Times', serif; in that order. In default Debian and openSUSE installation Linux Libertine and Georgia are not installed. The next candidate is Times which is provided by an old x11 bitmap font. In Fedora, Times as x11 font is not present, therefore it fallbacks to serif which the flatpak runtime environment provides as TeX Gyre Termes.

What we need is to remove x11 fonts so we can have that fallback mechanism just like with other distros.

**In Debian remove x11 fonts using:**
```
sudo apt remove xfonts-base xfonts-100dpi xfonts-75dpi
```

**In openSUSE based distros, use this code:**
```
sudo zypper remove xorg-x11-fonts xorg-x11-fonts-legacy
```
