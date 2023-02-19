From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: systemd doesn't respect fileSystems.<name>.depends
Date: Sun, 19 Feb 2023 16:25:31 +0000
Message-ID: <217179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217179
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
systemd doesn't respect the `depends` option for file systems. Usually this is ok because systemd will mount file systems in the correct topological ordering. The `depends` option is useful because it allows you to express dependencies on e.g. the file systems that an `overlay` FS's lower/upper/work directories exist on.

### Steps To Reproduce
This test *should* hang forever. Instead, it exits cleanly.

```nix
import ./nixos/tests/make-test-python.nix ({ lib, pkgs, ... }: {
  name = "should-hang";

  nodes.machine = {
    systemd.services.block-foo = {
      unitConfig.DefaultDependencies = false;
      serviceConfig = {
        ExecStart = "${pkgs.coreutils}/bin/sleep infinity";
        Type = "oneshot";
      };
    };

    virtualisation.fileSystems = {
      "/foo" = {
        device = "tmpfs";
        fsType = "tmpfs";
        options = ["nofail" "x-systemd.requires=block-foo.service" "x-systemd.after=block-foo.service"];
      };

      "/bar" = {
        device = "tmpfs";
        fsType = "tmpfs";
        depends = ["/foo"];
        # This would fix it:
        # options = ["x-systemd.requires-mounts-for=/foo"];                                                                                                                                   
      };
    };
  };

  testScript = ''                                                                                                                                                                             
    machine.wait_for_unit("bar.mount")                                                                                                                                                        
    machine.fail("mount | grep foo")                                                                                                                                                          
  '';
})
```

### Expected behavior
The `block-foo` service never exits, so `/foo` is never mounted, and therefore `/bar` should never be mounted. So the test should hang.

### Additional context
This is also a problem for systemd stage 1, but it's worse because we also have to account for the `/sysroot` prefix. We can fix this by adding `x-systemd.requires-mounts-for=` options for every dependency, and prefixing `/sysroot` for the systemd stage 1 file systems.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217179
