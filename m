From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.beautifulsoup4: 4.9.3 -> 4.10.0
Date: Sat, 18 Sep 2021 06:59:53 +0000
Message-ID: <137273.c922229036@nixpkgs.nixlore.dev>
In-Reply-To: <137273@nixpkgs.nixlore.dev>
References: <137273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137273#issuecomment-922229036
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`kitty` transitively fails as a result:
```
Bisect Log (14)
git bisect start 'master' 'HEAD~1000'
7125e04ca7a bad Merge pull request #138362 from r-ryantm/auto-update/crowdin-cli
dbf66bf852a good Merge pull request #137141 from r-ryantm/auto-update/flexget

git bisect good b6416616b2646561ca80b2d95398b322e53fb611
b6416616b26 good zoxide: 0.7.4 -> 0.7.5

git bisect bad 33134a7715135f1c4b1bd23860bf2e2c47003dcf
33134a77151 bad Merge pull request #137742 from r-ryantm/auto-update/coordgenlibs

git bisect good 6af98ae669bdf3c8de11537cf2e6788fe1080242
6af98ae669b good Merge pull request #137539 from danieldk/remove-maintainership

git bisect bad 3d1fe451d422aaa9d8b2234bb19776b771a25b06
3d1fe451d42 bad Merge pull request #137703 from aciceri/master

git bisect bad e0bf12865c2e87a6a4dc362eb0746f2c61d75f0b
e0bf12865c2 bad Merge pull request #137463 from imlonghao/borgmatic/1.5.18

git bisect bad 06971f9777d3355b8942459babe59a7be6a64a3b
06971f9777d bad libnbd: 1.9.3 -> 1.9.5

git bisect good 3ca823aa9a102d16fe686b63103cb885747eec3b
3ca823aa9a1 good Merge pull request #137538 from SuperSandro2000/gitstatus

git bisect good 8b13843f4e08c2d707acb8b558c012f0fb1cb314
8b13843f4e0 good Merge pull request #135751 from zhaofengli/promtail-allow-positions-file

git bisect good 364b5555ee04bf61ee0075a3adab4c9351a8d38c
364b5555ee0 good Merge pull request #137132 from Ma27/pi-sudo

git bisect good 5fae387b5940f2b7461491c202286baa19ce958b
5fae387b594 good Merge pull request #137511 from SFrijters/wine-6.17

git bisect bad 03f2cae1bb2741ee54b7d1bd85d26e03dd45ed01
03f2cae1bb2 bad Merge pull request #137273 from fabaff/bump-beautifulsoup4

git bisect bad 231dd103c7a0d3d62dc535b4b3b5aac78a3655fb
231dd103c7a bad python3Packages.beautifulsoup4: 4.9.3 -> 4.10.0

231dd103c7a0d3d62dc535b4b3b5aac78a3655fb is the first bad commit
```
