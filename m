From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libreoffice pulls in a number of build dependencies
Date: Wed, 05 Apr 2023 09:41:40 +0000
Message-ID: <224801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224801
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

libreoffice-qt pulls in a number of build dependencies at runtime.

I know, because I'm the doofus who created the mess.

Little bit of background:

In the past, in order to build the qt version of libreoffice, we used to heavily patch the build scripts in order to have LO find the various Qt and KDE dependencies.

It was error-prone, brittle and just generally a pain in the rear since by default the LO builder expects to find all Qt/KDE deps within the same prefix.

So the workaround was to use `symlinkJoin` to create a collection of all the dependencies and pass that to the LO builder.

This made it much easier to deal with, but it has the unintended side-effect of pulling in a shit-ton (metric, not imperial) of build dependencies.

``` sh
$ nix-store --query -R /nix/store/xh313a8kvlbwsy8yjimp8186jqjn1b9k-libreoffice-7.5.2.2-wrapped/ | grep -c dev$
132

$ nix-store --query -R /nix/store/byjldgsxk231rdk8cw564nam751w42r4-libreoffice-kde-dependencies-7.5.2.2 | grep -c dev$
88

$ nix path-info -Sh /nix/store/xh313a8kvlbwsy8yjimp8186jqjn1b9k-libreoffice-7.5.2.2-wrapped/
/nix/store/xh313a8kvlbwsy8yjimp8186jqjn1b9k-libreoffice-7.5.2.2-wrapped    2.5G

$ nix path-info -Sh /nix/store/byjldgsxk231rdk8cw564nam751w42r4-libreoffice-kde-dependencies-7.5.2.2 
/nix/store/byjldgsxk231rdk8cw564nam751w42r4-libreoffice-kde-dependencies-7.5.2.2         968.4M
```

So yeah, that needs to be fixed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224801
