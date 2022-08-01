From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5, libsForQt5: 5.14 -> 5.15 on darwin
Date: Mon, 01 Aug 2022 14:10:08 +0000
Message-ID: <184560.c1201258050@nixpkgs.nixlore.dev>
In-Reply-To: <184560@nixpkgs.nixlore.dev>
References: <184560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184560#issuecomment-1201258050
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason why qt5 was kept at qt5.12 on darwin was that qt5.qtwebengine is broken on x86_64-darwin for qt5.14+ as per https://github.com/NixOS/nixpkgs/blob/a6cb63cf4b30bc8203dd4a0d5661351d629d7491/pkgs/development/libraries/qt-5/modules/qtwebengine.nix#L261-L265

Since it seems qt5 was bumped to qt5.14, the default qt5.qtwebengine is already broken on x86_64-darwin and therefore we don't lose anything by bumping to qt5.15 (where qtwebengine is broken too).
