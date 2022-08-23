From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin sandbox breaks Go 1.18 vendor download
Date: Tue, 23 Aug 2022 03:53:48 +0000
Message-ID: <182889.c1223501129@nixpkgs.nixlore.dev>
In-Reply-To: <182889@nixpkgs.nixlore.dev>
References: <182889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182889#issuecomment-1223501129
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current commit in `master`:
```
commit f36a8ff7b8f97b4278492821e707e955efd5c422 (HEAD -> master, origin/master, origin/HEAD)
Author: happysalada <raphael@megzari.com>
Date:   Mon Aug 22 08:52:12 2022 -0400

    meilisearch: 0.23.1 -> 0.28.1
```
Output of patched `nix`:
```
$ nix-shell -I nixpkgs=$(pwd) -p nix
[nix-shell:~/src/repos/nixpkgs]$ which nix
/nix/store/lw3fkq29vacslwai4vqmpkw1ir4n26d9-nix-2.10.3/bin/nix
```
Changing `vendorSha256` to `lib.fakeSha256`:
```
[nix-shell:~/src/repos/nixpkgs]$ nix-build -A hakrawler
these 2 derivations will be built:
  /nix/store/a8zdll1c2cnlmp9pqhnprbnnjrrcp9nh-hakrawler-2.1-go-modules.drv
  /nix/store/w3lqygl6ijxmn3m9a624qbzjizvk4pnv-hakrawler-2.1.drv
building '/nix/store/a8zdll1c2cnlmp9pqhnprbnnjrrcp9nh-hakrawler-2.1-go-modules.drv'...
unpacking sources
unpacking source archive /nix/store/5l9890mpr5cw1dsyk11752l8i24awnxb-source
source root is source
patching sources
configuring
building
go: github.com/PuerkitoBio/goquery@v1.8.0: Get "https://proxy.golang.org/github.com/%21puerkito%21bio/goquery/@v/v1.8.0.mod": x509: OSStatus -26276
go: downloading github.com/gocolly/colly/v2 v2.1.1-0.20220308084714-a61109486557
go: github.com/PuerkitoBio/goquery@v1.8.0: Get "https://proxy.golang.org/github.com/%21puerkito%21bio/goquery/@v/v1.8.0.mod": x509: OSStatus -26276
error: builder for '/nix/store/a8zdll1c2cnlmp9pqhnprbnnjrrcp9nh-hakrawler-2.1-go-modules.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/w3lqygl6ijxmn3m9a624qbzjizvk4pnv-hakrawler-2.1.drv' failed to build
```
