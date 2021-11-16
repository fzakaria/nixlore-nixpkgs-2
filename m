From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sane: cleanup & new option
Date: Tue, 16 Nov 2021 19:03:34 +0000
Message-ID: <137028.c970579997@nixpkgs.nixlore.dev>
In-Reply-To: <137028@nixpkgs.nixlore.dev>
References: <137028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137028#issuecomment-970579997
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What was the reason for adding it to `sessionVariables` in the first place?

I [think] it was so applications using `sane-backends` would partially load their shared libraries from `LD_LIBRARY_PATH` ~~as then they would use the `.conf`s from the relative path (`/nix/store/...-sane-config/lib/sane/libsane-*` → `../../etc/sane.d`)~~
*(Edit: This is actually done with the `SANE_CONFIG_DIR` envvar, I missed that the first time I got this back into my head)*

Additionally `sane-backends` is overridden:
```nix
  overridenPkg = pkgs.sane-backends.override {
    scanSnapDriversUnfree = config.hardware.sane.drivers.scanSnap.enable;
    scanSnapDriversPackage = config.hardware.sane.drivers.scanSnap.package;
  };
```

Having looked at all of this in more detail now, it could be significantly simpler if we threw the `scanSnap` options out, although they were only introduced semi-recently, and so are probably still in use: https://github.com/NixOS/nixpkgs/pull/132074

Maybe an overlay? It's not a pretty sight but neither is the current predicament.
