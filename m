From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6ct and qt6Packages.qtstyleplugins-kvantum are not working together
Date: Tue, 17 Oct 2023 12:28:09 +0000
Message-ID: <239909.c1766317147@nixpkgs.nixlore.dev>
In-Reply-To: <239909@nixpkgs.nixlore.dev>
References: <239909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239909#issuecomment-1766317147
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so if I set:

```nix
# NixOS
qt = {
  enable = true;
  platformTheme = "qt5ct";
};
```

It works for both `qt5ct` and `qt6ct`, however:

```nix
# Home-Manager
qt = {
  enable = true;
  platformTheme = "qtct";
};
```

Only works in `qt5ct`, even if it basically does the same (export `QT_QPA_PLATFORMTHEME=qt5ct`). If you set both in NixOS and Home-Manager it also works.

So I assume the issue here is either that `qt5ct` only works when added to `environment.systemPackages` (but doesn't work with the Home-Manager equivalent, `home.packages`) or is that the NixOS module is adding extra packages that are missing in the Home-Manager module.
