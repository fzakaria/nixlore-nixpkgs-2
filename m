From: "HiPhish" <HiPhish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Please remove the game assets from Wargus
Date: Wed, 28 Dec 2022 09:16:30 +0000
Message-ID: <208078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208078
X-GitHub-Login: HiPhish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the `wargus` package downloads non-free assets from the internet:

```nix
data = runCommand "warcraft2" {
    buildInputs = [ unzip bchunk p7zip ];
    meta.license = lib.licenses.unfree;
  } ''
    unzip ${dataDownload} "Warcraft.II.Tides.of.Darkness/Warcraft II - Tides of Darkness (1995)/games/WarcrafD/cd/"{WC2BTDP.img,WC2BTDP.cue}
    bchunk "Warcraft.II.Tides.of.Darkness/Warcraft II - Tides of Darkness (1995)/games/WarcrafD/cd/"{WC2BTDP.img,WC2BTDP.cue} WC2BTDP
    rm -r Warcraft.II.Tides.of.Darkness
    7z x WC2BTDP01.iso
    rm WC2BTDP*.{iso,cdr}
    cp -r DATA $out
  '';
```

While I appreciate wanting to make wargus work out of the box, this has the result of making the entire package non-free. And the file size looks like this is the entire game, not the demo, which could make the entire package illegal. I believe that if anyone downloads wargus he already knows that the engine requires assets and how to add them from a legitimate copy of the game.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208078
