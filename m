From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems/zfs: load udev rules in stage 1 too
Date: Sat, 19 Aug 2023 01:07:47 +0000
Message-ID: <247431.c1684626045@nixpkgs.nixlore.dev>
In-Reply-To: <247431@nixpkgs.nixlore.dev>
References: <247431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247431#issuecomment-1684626045
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this fix works unless you have ZFS in initrd.

```nix
{ system ? builtins.currentSystem
, pkgs ? import ./. { inherit system; }
, systemdStage1 ? false
}:

with import ./nixos/lib/testing-python.nix { inherit system pkgs; };

makeTest {
  name = "foo";

  nodes.machine = { lib, ... }: {
    boot.supportedFilesystems = ["zfs"];
    networking.hostId = "deadbeef";
    boot.initrd.systemd.enable = systemdStage1;
  };

  testScript = ''
    assert "666" in machine.succeed("stat --format '%a' /dev/zfs")
  '';
}
```

This test fails on systemd 254 even with this PR, because ZFS isn't used in stage 1. If you change the assertion to `600`, it does succeed, so ZFS is in fact loaded. If you leave it at `666` and add `boot.initrd.supportedFilesystems = ["zfs"];`, it succeeds with this PR. All this behavior is consistent between scripted stage 1 and systemd stage 1.
