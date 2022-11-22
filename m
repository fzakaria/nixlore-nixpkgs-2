From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt6's lrelease and friends look in the wrong place for binaries
Date: Tue, 22 Nov 2022 04:03:11 +0000
Message-ID: <202293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202293
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Running `lrelease some_file.pro` breaks with qt6 as it's paths to various binaries are wrong while working fine with qt5.

Take the following PR as an example which adds a qt6 build of the gpxsee application: https://github.com/NixOS/nixpkgs/pull/202131

In the pre-patch

In the `preConfigure` we do this in order to get the translation files generated:

``` sh
lrelease gpxsee.pro
```

And while that is fine with qt5, using qt6, it errors out with:

``` sh
configuring                                      
sh: /nix/store/g9ajh1yq2ds1hrinjn07ihm6bvvyg2mz-qtbase-6.4.0/libexec/lrelease-pro: not found
```

This is because `lrelease-pro` is located in `qttools.dev` and not `qtbase.out`

Changing `preConfigure` to this:

``` sh
    ${qttools.dev}/libexec/lrelease-pro gpxsee.pro
```

Then just gives us this:

``` sh
configuring
sh: /nix/store/g9ajh1yq2ds1hrinjn07ihm6bvvyg2mz-qtbase-6.4.0/libexec/lprodump: not found
```

So basically our builder is looking in the wrong place.

Cc: @nickcao @nrdxp

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202293
