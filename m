From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 23.05: System asks for password for the encrypted SWAP partition that is not configured to mount
Date: Sun, 18 Jun 2023 18:30:41 +0000
Message-ID: <235984.c1596231904@nixpkgs.nixlore.dev>
In-Reply-To: <235984@nixpkgs.nixlore.dev>
References: <235984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235984#issuecomment-1596231904
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve also tried to use this overlay for nixpkgs:

``` nix
(self: super: {
  systemd = super.systemd.override {
    withCryptsetup = false;
    withHomed = false; # If this is not turned off it makes “withCryptsetup” required
  };
})
```

It feels like it causes the whole system to rebuild from scratch. After couple of hours of compiling it failed with:

```
error: builder for '/nix/store/7agkpgybs6swx0nxf415d2spl8fz4p9c-umockdev-0.17.17.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/6fxhqis0rr3apgpmqm5pma65i7shwkni-fwupd-1.8.15.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-openjdk-19.0.2+7.drv-0/source/build/linux-x86_64-server-release/buildtools': Directory not empty
error: 1 dependencies of derivation '/nix/store/d745r96jvpql7zv20xqc7i2yk3d2xzzm-upower-1.90.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d154h2hdxvhwwv5i5avzxm0d3m6kzdgd-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kdmipymfkvjv5bf875hg1j00fdlhgc8j-system-path.drv' failed to build
```

So no success here.
