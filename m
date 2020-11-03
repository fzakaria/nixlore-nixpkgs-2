From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Megasync fails to build
Date: Tue, 03 Nov 2020 14:42:35 +0000
Message-ID: <102634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102634
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Megasync isn't building any more, on unstable.

**To Reproduce**
Steps to reproduce the behavior:
1. Try to install Megasync with `nix-env -iA nixos.megasync`
2. Notice that the build fails. 

**Expected behavior**
Megasync would install correctly. 

**Additional context**

Some of the error is this: 

```
In file included from /nix/store/w9v6l1nacaw3gk63p3jjybrxk37jqji8-qtbase-5.14.2-dev/include/QtCore/qobject.h:47,
                 from /nix/store/w9v6l1nacaw3gk63p3jjybrxk37jqji8-qtbase-5.14.2-dev/include/QtCore/QObject:1,
                 from control/MegaDownloader.h:4,
                 from control/MegaDownloader.cpp:1:
/nix/store/w9v6l1nacaw3gk63p3jjybrxk37jqji8-qtbase-5.14.2-dev/include/QtCore/qstring.h:691:41: note: declared here
  691 |     QT_DEPRECATED static inline QString fromAscii(const char *str, int size = -1)
      |                                         ^~~~~~~~~
control/MegaDownloader.cpp:27:60: warning: 'static QString QString::fromAscii(const char*, int)' is deprecated [-Wdeprecated-declarations]
   27 |     if (!dir.exists() && !dir.mkpath(QString::fromAscii(".")))
      |                                                            ^
In file included from /nix/store/w9v6l1nacaw3gk63p3jjybrxk37jqji8-qtbase-5.14.2-dev/include/QtCore/qobject.h:47,
                 from /nix/store/w9v6l1nacaw3gk63p3jjybrxk37jqji8-qtbase-5.14.2-dev/include/QtCore/QObject:1,
                 from control/MegaDownloader.h:4,
                 from control/MegaDownloader.cpp:1:
/nix/store/w9v6l1nacaw3gk63p3jjybrxk37jqji8-qtbase-5.14.2-dev/include/QtCore/qstring.h:691:41: note: declared here
  691 |     QT_DEPRECATED static inline QString fromAscii(const char *str, int size = -1)
      |                                         ^~~~~~~~~
make[1]: Leaving directory '/build/source/src/MEGASync'
make: *** [Makefile:47: sub-MEGASync-make_first] Error 2
builder for '/nix/store/jn7ha1a71a7dcxkq9xpkssivhvd9mxm4-megasync-4.3.1.0.drv' failed with exit code 2
error: build of '/nix/store/jn7ha1a71a7dcxkq9xpkssivhvd9mxm4-megasync-4.3.1.0.drv' failed

```

**Notify maintainers**
@michojel 

See also #83833? 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/hfvjs6abgzadrv9f387v1ip5mr206jh9-bash-interactive-4.4-p23-dev
copying path '/nix/store/hfvjs6abgzadrv9f387v1ip5mr206jh9-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.1, NixOS, 21.03pre249162.1dc37370c48 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.8`
 - channels(root): `"nixos-21.03pre249162.1dc37370c48"`
 - channels(jon): `"home-manager, nixpkgs-21.03pre250049.4b30d5601da"`
 - nixpkgs: `/home/jon/.nix-defexpr/channels/nixpkgs`

```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102634
