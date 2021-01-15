From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rPackages.rJava does not build with Azul JDK
Date: Fri, 15 Jan 2021 01:17:31 +0000
Message-ID: <109419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109419
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`rPackages.rJava` won't install if the JDK is Azul.

**To Reproduce**
`~/.config/nixpkgs/overlays/java.nix`:
```
self: super:
with super; {
  jdk8 = zulu8;
  jdk = zulu8;
}
```
```
$ nix-shell -p rPackages.rJava
.....
checking Java support in R... present:
interpreter : '/nix/store/3xlg2rn1mkpypxd2xvz26xrlgfrbrmnr-zulu-8.48.0.53/jre/bin/java'
archiver    : '/nix/store/3xlg2rn1mkpypxd2xvz26xrlgfrbrmnr-zulu-8.48.0.53/bin/jar'
compiler    : '/nix/store/3xlg2rn1mkpypxd2xvz26xrlgfrbrmnr-zulu-8.48.0.53/bin/javac'
header prep.: '/nix/store/3xlg2rn1mkpypxd2xvz26xrlgfrbrmnr-zulu-8.48.0.53/bin/javah'
cpp flags   : '-I/nix/store/3xlg2rn1mkpypxd2xvz26xrlgfrbrmnr-zulu-8.48.0.53/include/'
java libs   : '-L/nix/store/3xlg2rn1mkpypxd2xvz26xrlgfrbrmnr-zulu-8.48.0.53/jre/lib/amd64/server -ljvm'
checking whether Java run-time works... yes
checking whether -Xrs is supported... yes
checking whether -Xrs will be used... yes
checking whether JVM will be loaded dynamically... no
checking whether JNI programs can be compiled... configure: error: Cannot compile a simple JNI program. See config.log for details.

Make sure you have Java Development Kit installed and correctly registered in R.
If in doubt, re-run "R CMD javareconf" as root.

ERROR: configuration failed for package 'rJava'
* removing '/nix/store/d8r376x3dhgdpzpjs1c4lbmyi41z7d0w-r-rJava-0.9-13/library/rJava'
builder for '/nix/store/7g0i92kkdian0jsh9b00w4gp5whss093-r-rJava-0.9-13.drv' failed with exit code 1
error: build of '/nix/store/7g0i92kkdian0jsh9b00w4gp5whss093-r-rJava-0.9-13.drv' failed
```

**Notify maintainers**
@peti @michelk @mimame @fpletz 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 3.10.0-1160.11.1.el7.x86_64, Red Hat Enterprise Linux Server, 7.9 (Maipo)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixpkgs-21.03pre261451.f53c431645d"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - rPackages.rJava
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109419
