From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: fix plugin path discovery for Qt 6
Date: Fri, 09 Jun 2023 03:27:07 +0000
Message-ID: <236770.c1583911454@nixpkgs.nixlore.dev>
In-Reply-To: <236770@nixpkgs.nixlore.dev>
References: <236770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236770#issuecomment-1583911454
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If your only concern is to properly use fcitx5, The fcitx5 nixos modules (`nixos/modules/i18n/input-method/fcitx5.nix`) do properly set `QT_PLUGIN_PATH` so it just works. If your concern is to make the qt plugins installed in profiles (e.g. via nix-env -i or systemPackages) work, you can set `qt.enable = true;`, which has the side effect of bringing all the profile paths into `QT_PLUGIN_PATH`, making them work as they already do in qt5. And for the patch, it is kind of redundant and should be dropped. After all, our qt6 packaging is radically different from the qt5 one, consistency is not that much a priority here.
