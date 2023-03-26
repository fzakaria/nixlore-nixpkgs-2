From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Sun, 26 Mar 2023 23:55:09 +0000
Message-ID: <221229.c1484279937@nixpkgs.nixlore.dev>
In-Reply-To: <221229@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#issuecomment-1484279937
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like there's also a simpler/different way to get that environment variable right: https://github.com/NixOS/nixpkgs/blob/0dc13f46fa554db7b4168c33022fe69629e65349/nixos/modules/config/qt.nix#L110-L113

Setting `qt.enable = true;` in my repro removes the need for setting `QT_PLUGIN_PATH` manually, but it still requires that `qt6.qtwayland` is installed.

However, after searching around, it looks like it's expected for the anki package to deal with this itself. This understanding is based on reading https://github.com/NixOS/nixpkgs/pull/174946 and https://github.com/NixOS/nixpkgs/issues/219724

I'll update this PR based on those above issues, which should make it launch under wayland without needing any of this extra fiddling (at the expense of increasing the package size for us X users, but that's fine)
