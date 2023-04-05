From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice pulls in a number of build dependencies
Date: Wed, 05 Apr 2023 13:21:17 +0000
Message-ID: <224801.c1497477339@nixpkgs.nixlore.dev>
In-Reply-To: <224801@nixpkgs.nixlore.dev>
References: <224801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224801#issuecomment-1497477339
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the output of:

```
$ nix why-depends --all --precise .\#libreoffice-qt.unwrapped .\#libsForQt5.qtbase.dev
```

It might also be related to my commit disabling the multiple outputs of `libreoffice.unwrapped` - [`699d543` (#221192)](https://github.com/NixOS/nixpkgs/pull/221192/commits/699d543e9ef64d3a6c5819dc19b6495762122a09). Maybe we should just use `removeReferencesTo`? See also output of:

```
$ nix why-depends --precise .\#libreoffice-qt.unwrapped .\#libsForQt5.qtbase.dev
/nix/store/m68bzwyy9c1yfdnb73xh10n84py5g92w-libreoffice-7.4.2.3
└───lib/libreoffice/program/libkf5be1lo.so: …LIBO_UDK_4.1.$ORIGIN:/nix/store/vij2dh1aih2r8ys36xl3acy1b5v9c3fn-libreoffice-kde-dependencies-7.…
    → /nix/store/vij2dh1aih2r8ys36xl3acy1b5v9c3fn-libreoffice-kde-dependencies-7.4.2.3
    └───bin/fixqt4headers.pl -> /nix/store/fw9yfvms4j7ifa08f72ib16cvmmjzl7y-qtbase-5.15.8-dev/bin/fixqt4headers.pl
        → /nix/store/fw9yfvms4j7ifa08f72ib16cvmmjzl7y-qtbase-5.15.8-dev
```

For sure trying to stop using this `symlinkJoin`ed derivation will be a good attempt.
