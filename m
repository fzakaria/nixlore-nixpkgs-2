From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use different versions of nixpkgs for the nodes than the one used for the nixos test
Date: Tue, 11 Oct 2022 23:32:54 +0000
Message-ID: <195600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195600
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

In nixos tests (that runs a qemu VM running nixos nodes that you can control thanks to python scripts) it is not possible to decouple the version of nixpkgs used to install qemu/python from the nixpkgs version run by nodes. It can have multiple issues in particular when doing `git bisect` to find a regression in nixpkgs:
1. first, you may want to keep a fixed version of qemu in your tests to be sure that the problem comes from the config and not from the test environment
2.  most of commits are impossible to build in a reasonable time because hydra does not build all packages and therefore I cannot rely on its binary cache. However, in many cases the build is due to some changes on qemu/the python scripts used by the qemu test, that I don't need/want to change.

Another application would be to have each node using a different nixpkgs to ensure for instance that a service is still working if not all machines are using the same nixpkgs (and produce a reproducible test case if not).

I tried to mitigate this issue by changing the `pkgs` in the test but as far as I see it does not work as expected. I also tried to just replace a single module, but because this module is used elsewhere in the system it breaks other things.

To train you can use e.g, this test that fails somewhere in between 21.05 and now:
```
import nixos/tests/make-test-python.nix ({...} :

{
  name = "swapping-keyboard-keys";

  machine = { pkgs, ... }:
    {
      documentation.enable = false;
      users.users.root.password = "";
      services.udev.extraHwdb =
        ''
          evdev:name:AT Translated Set 2 keyboard:*
           KEYBOARD_KEY_2c=x  # z -> x
           KEYBOARD_KEY_2d=z  # x -> z
        '';
    };

  testScript =
    ''
      machine.start()
      machine.wait_for_unit("getty.target")
      machine.sleep(2)
      machine.send_chars("root\n")
      machine.sleep(2)
      machine.send_key("ret")
      machine.sleep(2)
      machine.send_chars("echo zx > /test\n")
      machine.wait_for_file("/test")
      machine.succeed("grep -q xz /test")
    '';
})
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195600
