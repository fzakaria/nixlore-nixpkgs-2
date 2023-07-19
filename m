From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip: parallelise stripping
Date: Wed, 19 Jul 2023 18:15:45 +0000
Message-ID: <207101.c1642541236@nixpkgs.nixlore.dev>
In-Reply-To: <207101@nixpkgs.nixlore.dev>
References: <207101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207101#issuecomment-1642541236
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims that 70945eb79bae07d272105d21c6cf50d2ed3a5e20 `setup-hooks/strip: parallelise stripping` broke `config.system.build.extraUtils` build in `nixos` (or a `nixosTests.systemd-boot.basic`, but it has bigger closure):

```
$ nix build -f. nixosTests.systemd-boot.basic -L
...
error: builder for '/nix/store/z49b3d7mj099bnggk224fpxsnsi6w9g7-extra-utils.drv' failed with exit code 1;
       last 10 log lines:
       > Copying libs for executable /nix/store/m1lq76v3jp321nyvf02x09v69xm97prh-extra-utils/bin/lvm
       > '/nix/store/ikvpyzyygbdvb5p5a27136r7glwf6rqm-systemd-minimal-253.6/lib/libsystemd.so.0.36.0' -> '/nix/store/m1lq76v3jp321nyvf02x09v69xm97prh-extra-utils/lib/libsystemd.so.0'
       > '/nix/store/51xaj8ksganbv0lj23df2yp6b79fsfhb-libaio-0.3.113/lib/libaio.so.1.0.2' -> '/nix/store/m1lq76v3jp321nyvf02x09v69xm97prh-extra-utils/lib/libaio.so.1'
       > Copying libs for executable /nix/store/m1lq76v3jp321nyvf02x09v69xm97prh-extra-utils/bin/scsi_id
       > Copying libs for executable /nix/store/m1lq76v3jp321nyvf02x09v69xm97prh-extra-utils/bin/systemd-sysctl
       > Copying libs for executable /nix/store/m1lq76v3jp321nyvf02x09v69xm97prh-extra-utils/bin/tune2fs
       > Copying libs for executable /nix/store/m1lq76v3jp321nyvf02x09v69xm97prh-extra-utils/bin/udevadm
       > Copying libs for executable /nix/store/m1lq76v3jp321nyvf02x09v69xm97prh-extra-utils/bin/v4l_id
       > Copying libs for executable /nix/store/m1lq76v3jp321nyvf02x09v69xm97prh-extra-utils/lib/ld-linux-x86-64.so.2
       > stripping (with command  and flags -s) in  /nix/store/m1lq76v3jp321nyvf02x09v69xm97prh-extra-utils/lib /nix/store/m1lq76v3jp321nyvf02x09v69xm97prh-extra-utils/bin
       For full logs, run 'nix log /nix/store/z49b3d7mj099bnggk224fpxsnsi6w9g7-extra-utils.drv'.
```

Might have something to do with multiple symlinks on the same binary.
