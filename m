From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gegl=5F0=5F4:_0.4.26_=E2=86=92_0.4.28?=
Date: Thu, 18 Mar 2021 06:41:04 +0000
Message-ID: <116478.c801673275@nixpkgs.nixlore.dev>
In-Reply-To: <116478@nixpkgs.nixlore.dev>
References: <116478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116478#issuecomment-801673275
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change is causing a runtime issue with GIMP A dialog box appears with the following message:

```
GEGL operation missing!

GIMP requires the GEGL operation "gegl:introspect".
This operation cannot be found. Check your
GEGL install and ensure it has been compiled
with any dependencies required for GIMP.
```

I used `git bisect` to locate the commit and `nix run nixpkgs.gimp --command gimp` to test:

```
git bisect start
# good: [7fcc4a8a84d6a6a1b07c0e375d55e991749e786d] Merge pull request #115990 from r-ryantm/auto-update/helm
git bisect good 7fcc4a8a84d6a6a1b07c0e375d55e991749e786d
# bad: [623851e197da048a7130969cf6cdc5ab134419ed] Merge pull request #115669 from r-ryantm/auto-update/turbovnc
git bisect bad 623851e197da048a7130969cf6cdc5ab134419ed
# good: [54fe2547f92aa6f40d1bbd9ba89752a8e3a93f9b] Merge pull request #116194 from r-ryantm/auto-update/shipyard
git bisect good 54fe2547f92aa6f40d1bbd9ba89752a8e3a93f9b
# good: [7d804ec1692d96c3810710098849531d8ca81d4d] k6: 0.30.0 -> 0.31.0
git bisect good 7d804ec1692d96c3810710098849531d8ca81d4d
# good: [4d56318fcaf4046e62eb1b1177e584db994f2ade] Merge pull request #116389 from r-ryantm/auto-update/MIDIVisualizer
git bisect good 4d56318fcaf4046e62eb1b1177e584db994f2ade
# good: [2926759b15bfd2c8805915a016ca0351c422c81c] Merge pull request #116309 from primeos/ungoogled-chromium
git bisect good 2926759b15bfd2c8805915a016ca0351c422c81c
# bad: [cbd71a8732f4f635a4742876cfccbf5b7b3f9544] Merge pull request #116343 from nh2/onlyoffice-bin
git bisect bad cbd71a8732f4f635a4742876cfccbf5b7b3f9544
# bad: [0bda4788f0f1694e8f4b8a075cdb63f59d442bb5] Merge pull request #116478 from jtojnar/gegl-0.4.28
git bisect bad 0bda4788f0f1694e8f4b8a075cdb63f59d442bb5
# good: [8989d8f457875bbf62c12cdbde8a8658c1e26a4b] Merge pull request #116137 from AndersonTorres/new-xa
git bisect good 8989d8f457875bbf62c12cdbde8a8658c1e26a4b
# good: [84b4bd544e8ef024a834f62a51529a5ef8860a6f] Merge pull request #116470 from davidak/jbidwatcher
git bisect good 84b4bd544e8ef024a834f62a51529a5ef8860a6f
# bad: [f63098a9c52fe7e93dba3af880e8fe714d86935c] gegl_0_4: 0.4.26 → 0.4.28
git bisect bad f63098a9c52fe7e93dba3af880e8fe714d86935c
# first bad commit: [f63098a9c52fe7e93dba3af880e8fe714d86935c] gegl_0_4: 0.4.26 → 0.4.28
```
