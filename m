From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtbase depends on gdb via valgrind
Date: Fri, 30 Dec 2022 15:02:13 +0000
Message-ID: <208246.c1367960693@nixpkgs.nixlore.dev>
In-Reply-To: <208246@nixpkgs.nixlore.dev>
References: <208246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208246#issuecomment-1367960693
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


... so `-6.4.1-dev` should not be there

[pkgs/development/libraries/quazip/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/quazip/default.nix)

```
nix why-depends --all --precise nixpkgs#mozillavpn nixpkgs#valgrind.dev | cat 
/nix/store/lwdncnz9qki7alj7h6976b5fpdaap8il-mozillavpn-2.12.0
└───bin/.mozillavpn-wrapped: …d object to click on./nix/store/y1m61ayisqmp29ckzi0qq4fp640qfl3l-qtbase-6.4.1-dev/include/QtTest…
    → /nix/store/y1m61ayisqmp29ckzi0qq4fp640qfl3l-qtbase-6.4.1-dev
    └───nix-support/propagated-build-inputs: …atrie-2019-12-20-dev /nix/store/0wvf5i2lj5nhadwk7xr6pf121sihkqyx-valgrind-3.20.0-dev /nix/store/…
        → /nix/store/0wvf5i2lj5nhadwk7xr6pf121sihkqyx-valgrind-3.20.0-dev
```

&rarr; /nix/store/y1m61ayisqmp29ckzi0qq4fp640qfl3l-qtbase-6.4.1-dev/include/QtTest/qtestmouse.h

[pkgs/tools/networking/mozillavpn/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/networking/mozillavpn/default.nix)

```
nix why-depends --all --precise nixpkgs#mozillavpn nixpkgs#gdb | cat 
/nix/store/lwdncnz9qki7alj7h6976b5fpdaap8il-mozillavpn-2.12.0
└───bin/.mozillavpn-wrapped: …d object to click on./nix/store/y1m61ayisqmp29ckzi0qq4fp640qfl3l-qtbase-6.4.1-dev/include/QtTest…
    → /nix/store/y1m61ayisqmp29ckzi0qq4fp640qfl3l-qtbase-6.4.1-dev
    └───nix-support/propagated-build-inputs: …atrie-2019-12-20-dev /nix/store/0wvf5i2lj5nhadwk7xr6pf121sihkqyx-valgrind-3.20.0-dev /nix/store/…
        → /nix/store/0wvf5i2lj5nhadwk7xr6pf121sihkqyx-valgrind-3.20.0-dev
        └───include/valgrind/config.h: …*/.#define GDB_PATH "/nix/store/6aclbdirjcsdi50vs6p3072vlpxc1k8f-gdb-12.1/bin/gdb"../* Define to…
            → /nix/store/6aclbdirjcsdi50vs6p3072vlpxc1k8f-gdb-12.1
```

&rarr; /nix/store/y1m61ayisqmp29ckzi0qq4fp640qfl3l-qtbase-6.4.1-dev/include/QtTest/qtestmouse.h

[pkgs/development/libraries/qt-6/modules/qtdoc.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-6/modules/qtdoc.nix)

```
nix why-depends --all --precise nixpkgs#qt6.qtdoc nixpkgs#valgrind.dev | cat 
/nix/store/pd6sr614vhpplhi4ccnrxvcqyby1hcf6-qtdoc-6.4.1
└───nix-support/propagated-build-inputs: …/nix/store/5lxcmxn5xyfv9v7l1gjl0fnlz90ry9is-qtdeclarative-6.4.1-dev …
    → /nix/store/5lxcmxn5xyfv9v7l1gjl0fnlz90ry9is-qtdeclarative-6.4.1-dev
    ├───nix-support/propagated-build-inputs: …/nix/store/y1m61ayisqmp29ckzi0qq4fp640qfl3l-qtbase-6.4.1-dev /nix/store/rl2…
    │   → /nix/store/y1m61ayisqmp29ckzi0qq4fp640qfl3l-qtbase-6.4.1-dev
    │   └───nix-support/propagated-build-inputs: …atrie-2019-12-20-dev /nix/store/0wvf5i2lj5nhadwk7xr6pf121sihkqyx-valgrind-3.20.0-dev /nix/store/…
    │       → /nix/store/0wvf5i2lj5nhadwk7xr6pf121sihkqyx-valgrind-3.20.0-dev
```

&rarr; propagatedBuildInputs

[pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix)

```
nix why-depends --all --precise nixpkgs#qt6.qtvirtualkeyboard nixpkgs#valgrind.dev | cat 
/nix/store/hr3vb2h7790k0svpczc719bkw2v78syd-qtvirtualkeyboard-6.4.1
├───nix-support/propagated-build-inputs: …/nix/store/y1m61ayisqmp29ckzi0qq4fp640qfl3l-qtbase-6.4.1-dev /nix/store/5lx…
│   → /nix/store/y1m61ayisqmp29ckzi0qq4fp640qfl3l-qtbase-6.4.1-dev
│   └───nix-support/propagated-build-inputs: …atrie-2019-12-20-dev /nix/store/0wvf5i2lj5nhadwk7xr6pf121sihkqyx-valgrind-3.20.0-dev /nix/store/…
│       → /nix/store/0wvf5i2lj5nhadwk7xr6pf121sihkqyx-valgrind-3.20.0-dev
```

&rarr; propagatedBuildInputs

also may be relevant: in `qtModule`, `qtInputs` are copied to `propagatedBuildInputs`

https://github.com/NixOS/nixpkgs/blob/8507321ef814735e8cdd24047dd191bc0a0b228c/pkgs/development/libraries/qt-6/qtModule.nix#L23
