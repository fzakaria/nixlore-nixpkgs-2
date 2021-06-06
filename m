From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] haskellPackages: update stackage and hackage
Date: Sun, 06 Jun 2021 22:04:54 +0000
Message-ID: <125977.c855470168@nixpkgs.nixlore.dev>
In-Reply-To: <125977@nixpkgs.nixlore.dev>
References: <125977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125977#issuecomment-855470168
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC 8.10.5 failure on my mac, seems like a (lack of) sandboxing issue:
```
ln -s ghc-8.10.5 "/nix/store/qjixylxsm5rv0zn7zvzz2pfjpifwcq25-ghc-8.10.5/bin/ghc"
/nix/store/yzvj23zkg314xjywc3dmzdlqchkqq4m0-coreutils-8.32/bin/install -c -m 755 -d "/nix/store/qjixylxsm5rv0zn7zvzz2pfjpifwcq25-ghc-8.10.5/share/man"
/nix/store/yzvj23zkg314xjywc3dmzdlqchkqq4m0-coreutils-8.32/bin/install -c -m 755 -d "/nix/store/qjixylxsm5rv0zn7zvzz2pfjpifwcq25-ghc-8.10.5/share/man/man1"
/nix/store/yzvj23zkg314xjywc3dmzdlqchkqq4m0-coreutils-8.32/bin/install -c -m 644  docs/users_guide/build-man/ghc.1 "/nix/store/qjixylxsm5rv0zn7zvzz2pfjpifwcq25-ghc-8.10.5/share/man/man1"
if [ -e "/usr/bin/xattr" ]; then "/usr/bin/xattr" -c -r .; fi
Traceback (most recent call last):
  File "/usr/bin/xattr-2.7", line 7, in <module>
    from pkg_resources import load_entry_point
  File "/nix/store/h9832pvm0airim7nfc5n7xvqqb7hzl24-python3.8-setuptools-54.2.0/lib/python3.8/site-packages/pkg_resources/__init__.py", line 1367
    raise SyntaxError(e) from e
                            ^
SyntaxError: invalid syntax
make[1]: *** [ghc.mk:833: install_darwin] Error 1
make: *** [Makefile:128: install] Error 2
builder for '/nix/store/rqjwrp4j5zy8r8wn47l3mqkpfc1105c4-ghc-8.10.5.drv' failed with exit code 2
cannot build derivation '/nix/store/an3yqv76k9r9b2yr4syav49q886krfbz-hello-1.0.0.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/an3yqv76k9r9b2yr4syav49q886krfbz-hello-1.0.0.2.drv' failed
```
I'll look into making GHC take xattr from the right location.
