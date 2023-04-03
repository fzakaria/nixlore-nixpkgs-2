From: "gurgelff" <gurgelff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: hunspellDicts.pt_BR
Date: Mon, 03 Apr 2023 20:18:46 +0000
Message-ID: <224527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224527
X-GitHub-Login: gurgelff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Hunspell Brazilian Portuguese dictionary

**Metadata**

* homepage URL: [https://pt-br.libreoffice.org/projetos/vero](https://pt-br.libreoffice.org/projetos/vero)
* source URL: [https://pt-br.libreoffice.org/assets/Uploads/PT-BR-Documents/VERO/VeroptBR3215AOC.oxt](https://pt-br.libreoffice.org/assets/Uploads/PT-BR-Documents/VERO/VeroptBR3215AOC.oxt)
* licenses: LGPL V3, or Mozilla Public License (MPL)
* platforms: Multiplatform (OXT file)

**Other Resources**

Here's the PKBUILD taken from Arch's AUR package hunspell-pt-br 3.2.15-1, which can help with the package creation:
```bash

# Maintainer: Pedro Gabriel Drumond Pereira <pedrogabriel at dcc.ufmg.br>
# Contributor: Rafael D Martins <raziel_takato at hotmail dotcom>
# Contributor: Daniel Felipe Reis Apolinario <dapolinario at gmail dotcom>
# Contributor: Bernardo Barros <bernardobarros at gmail dotcom>
# Contributor: Robson R S Peixoto <robsonpeixoto at gmail dotcom>

pkgname=hunspell-pt-br
pkgver=3.2.15
pkgrel=1
pkgdesc="Brazillian Portuguese grammar, spelling and hyphenation checker to hunspell"
arch=(any)
url="http://pt-br.libreoffice.org/projetos/vero"
license=('LGPL3' 'MPL')
optdepends=('hunspell:  the spell checking libraries and apps')
source=('https://pt-br.libreoffice.org/assets/Uploads/PT-BR-Documents/VERO/VeroptBR3215AOC.oxt')
md5sums=('ddfe6249452b2bfd1fe4cd95b3b0120e')

#based it in the community build for hunspell-hu-HU
package() {
  cd "$srcdir"
  install -dm755 ${pkgdir}/usr/share/hunspell
  install -m644 -t $pkgdir/usr/share/hunspell pt_BR.dic pt_BR.aff

  # the symlinks
  install -dm755 ${pkgdir}/usr/share/myspell/dicts
  pushd $pkgdir/usr/share/myspell/dicts
     for file in $pkgdir/usr/share/hunspell/*; do
       ln -sv /usr/share/hunspell/$(basename $file) .
     done
  popd

  # docs
  install -Dm644 README_pt_BR.txt $pkgdir/usr/share/doc/$pkgname/README_pt_BR.txt
}

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224527
