From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: use cfg.package in systemPackages to avoid confusion
Date: Sun, 12 Jun 2022 08:25:55 +0000
Message-ID: <177048.c1153101204@nixpkgs.nixlore.dev>
In-Reply-To: <177048@nixpkgs.nixlore.dev>
References: <177048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177048#issuecomment-1153101204
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libfido`, while being a dependency of `sytemd`, also needs a systemd to link against to be built.

As you can see in `all-packages.nix`, we pass `systemdMinimal` into it:

```
  libfido2 = callPackage ../development/libraries/libfido2 {
    udev = systemdMinimal;
  };
```

Setting `systemd.package` will only replace the leaf systemd, it's meant to be used to quickly test another variant of systemd running, without having to recompile the world. If you want to build `libfido2` with another systemd, you need to go the override path (and do all these rebuilds).
