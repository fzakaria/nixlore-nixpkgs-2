From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: rework packaging of qt modules (part 2)
Date: Fri, 14 Apr 2023 10:25:19 +0000
Message-ID: <226018.c1508292311@nixpkgs.nixlore.dev>
In-Reply-To: <226018@nixpkgs.nixlore.dev>
References: <226018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226018#issuecomment-1508292311
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

telegram-desktop: 1.6G -> 1.7G
calibre: 2.1G -> 2.2G
```
nix store diff-closures /nix/store/<before>-calibre-6.15.1 /nix/store/<after>-calibre-6.15.1
pkg-config: ∅ → 0.29.2, +644.7 KiB
pkg-config-wrapper: ∅ → 0.29.2, +11.0 KiB
python3.10-PyQt6: -122.4 KiB
qtbase: +25939.4 KiB
qtdeclarative: +7816.0 KiB
qtlanguageserver: +309.4 KiB
qtmultimedia: +588.0 KiB
qtpositioning: +322.2 KiB
qtquick3d: +1420.1 KiB
qtserialport: +60.6 KiB
qtshadertools: +72.4 KiB
qtsvg: +149.0 KiB
qtwayland: +2385.4 KiB
qtwebchannel: +84.9 KiB
qtwebengine: +4721.0 KiB
qtwebsockets: +94.2 KiB
strip.sh: ∅ → ε
```
Somewhere close to 100M, I think the tradeoff is worthwhile.

Edit: The majority of the 100M is from python, within the shebang of two seemingly unimportant scripts.
