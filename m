From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6.qtbase: qmake looking for lrelease in wrong package
Date: Sun, 05 Feb 2023 16:30:48 +0000
Message-ID: <214765.c1418120916@nixpkgs.nixlore.dev>
In-Reply-To: <214765@nixpkgs.nixlore.dev>
References: <214765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214765#issuecomment-1418120916
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/nix/store/8l5a48mrxfnfr1fnq4aa2zcyf183c942-qtbase-6.4.0-dev/mkspecs/features/lrelease.prf

> `lrelease.commands = $$QMAKE_LRELEASE ${QMAKE_FILE_IN} $$QMAKE_LRELEASE_FLAGS -qm ${QMAKE_FILE_OUT}`

please grep your makefiles for `QMAKE_LRELEASE` ... where is it defined?

edit: probably not defined.
by default, qmake uses binaries from its own dirname

```
/nix/store/8l5a48mrxfnfr1fnq4aa2zcyf183c942-qtbase-6.4.0-dev/bin/qmake
/nix/store/8l5a48mrxfnfr1fnq4aa2zcyf183c942-qtbase-6.4.0-dev/bin/lrelease
```

maybe try to set the path in your project file like

```
QMAKE_LRELEASE = /nix/store/...
```

potential fix

```
echo QMAKE_LRELEASE = ${qttools}/bin/lrelease >> $dev/mkspecs/features/lrelease.prf
```
