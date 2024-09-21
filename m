From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd: A volatile `/` (i.e. on a tmpfs) does not work with the systemd initrd and 9p mounts
Date: Sat, 21 Sep 2024 02:42:40 +0000
Message-ID: <240175.c2364956973@nixpkgs.nixlore.dev>
In-Reply-To: <240175@nixpkgs.nixlore.dev>
References: <240175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240175#issuecomment-2364956973
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this works probabilistically.

```
with import ./. {};

nixosTest {
  name = "foo";
  nodes.machine = {
    boot.initrd.systemd.enable = true;
    virtualisation.diskImage = null;
  };
  testScript = ''
    machine.wait_for_unit("multi-user.target")
  '';
}
```

Sometimes it succeeds, and sometimes it fails with `mount: /sysroot/tmp/xchg: special device xchg does not exist.` for one of the 9p file systems.
