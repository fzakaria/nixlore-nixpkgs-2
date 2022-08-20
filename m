From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidal-hifi: patch out Exec's absolute path in .desktop file
Date: Sat, 20 Aug 2022 20:23:33 +0000
Message-ID: <186130.c1221402320@nixpkgs.nixlore.dev>
In-Reply-To: <186130@nixpkgs.nixlore.dev>
References: <186130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186130#issuecomment-1221402320
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the following fixes the icons for me:
```
            for size in 48 64 128 256 512; do
              mkdir -p $out/share/icons/hicolor/''${size}x''${size}/apps/
              convert $out/share/icons/hicolor/0x0/apps/tidal-hifi.png \
                -resize ''${size}x''${size} \
                $out/share/icons/hicolor/''${size}x''${size}/apps/tidal-hifi.png
            done 
```

Thoughts? Adds imagemagick as a dep.
