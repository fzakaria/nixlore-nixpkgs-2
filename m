From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6ct and qt6Packages.qtstyleplugins-kvantum are not working together
Date: Tue, 17 Oct 2023 12:53:05 +0000
Message-ID: <239909.c1766359849@nixpkgs.nixlore.dev>
In-Reply-To: <239909@nixpkgs.nixlore.dev>
References: <239909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239909#issuecomment-1766359849
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I double checked the packages that the NixOS modules adds vs Home-Manager and it doesn't seem they're doing anything different (both add `libsForQt5.qtstyleplugin-kvantum` and `qt6Packages.qtstyleplugin-kvantum` when `qt.platformTheme = "qt{,5}ct"` is set). So I assume it is something that `environment.systemPackages` is doing that makes it work.

I am also curious why `home.packages` works in `qt5ct` and not in `qt6ct`. Maybe whatever `qt5ct` is doing could be backported to `qt6ct` so this could be fixed for every use case.
