From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: remove nss from LD_LIBRARY_PATH
Date: Mon, 12 Sep 2022 10:57:31 +0000
Message-ID: <186603.c1243566453@nixpkgs.nixlore.dev>
In-Reply-To: <186603@nixpkgs.nixlore.dev>
References: <186603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186603#issuecomment-1243566453
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can get Discord to run fine with an empty `libPath` by adding the libs that show up in `LD_DEBUG=libs` to `DT_NEEDED` (see below), but I have no idea if this is robust. For example, Discord runs fine without `libuuid.so` in `DT_NEEDED` or `LD_LIBRARY_PATH`, but https://github.com/NixOS/nixpkgs/issues/90265 suggests that it was needed in the past. I am worried that Discord might load its libraries lazily or something and thus my tests aren't enough to detect all the libs that are needed.

```
        --add-needed libXcursor.so \
        --add-needed libXi.so \
        --add-needed libXrender.so \
        --add-needed libXss.so \
        --add-needed libappindicator3.so \
        --add-needed libatomic.so \
        --add-needed libblkid.so \
        --add-needed libdbusmenu-glib.so \
        --add-needed libfontconfig.so \
        --add-needed libfreetype.so \
        --add-needed libglapi.so \
        --add-needed libmount.so \
        --add-needed libpulse.so \
        --add-needed libssp.so \
        --add-needed libstdc++.so \
        --add-needed libsystemd.so \
```
