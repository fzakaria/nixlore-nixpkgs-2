From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `qtct` is generally poorly supported by NixOS/HM
Date: Thu, 19 Oct 2023 21:07:02 +0000
Message-ID: <260696.c1771706981@nixpkgs.nixlore.dev>
In-Reply-To: <260696@nixpkgs.nixlore.dev>
References: <260696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260696#issuecomment-1771706981
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Indeed, setting the module for both worked, and even enabled `pinentry-qt` to use the Kvantum style correctly. Unfortunately, the same problem occurs as with `xdg-desktop-portal-lxqt`: the application doesn't use the icon theme set by `qt5ct`.

Without more info this looks like an issue with your config. Maybe `pinentry-qt` is not getting your config because it is a system service and you set `qt5ct` configuration only for your user?

> After checking, this also affects `pinentry-qt` which is defined by the NixOS module `gnupg`.

Huh, this can be an issue with NixOS module not loading the required environment variables. Sadly different from Home Manager (that runs user services), it is not recommended to just import environment variables at the system level (e.g.: `systemctl import-environment`).

You can manually workaround this by setting `QT_QPA_PLATFORMTHEME` and `QT_STYLE_OVERRIDE` inside the `pinentry-qt` service, it should work.
