From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QEMU Agent module on unstable is broken
Date: Mon, 22 Feb 2021 14:25:44 +0000
Message-ID: <113909.c783412094@nixpkgs.nixlore.dev>
In-Reply-To: <113909@nixpkgs.nixlore.dev>
References: <113909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113909#issuecomment-783412094
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce with this ugly test 
```nix
import ./make-test-python.nix ({ pkgs, ... }: {
  name = "qemu";
  meta = with pkgs.lib.maintainers; {
    maintainers = [ shamilton ];
  };

  nodes = {
    machine = { pkgs, lib, ... }: {
      services.qemuGuest.enable = true;
    };

  };

  testScript = { nodes, ... }: ''
    start_all()
    machine.succeed("systemctl start qemu-guest-agent.service 1>&2")
    machine.succeed("journalctl -xe -u qemu-guest-agent.service 1>&2")
    machine.wait_for_unit("qemu-guest-agent.service")
  '';
})
```

Output : 
```
machine # [    7.603503] qemu-ga[816]: 1614004636.622511: critical: failed to write persistent state to /nix/store/rhsqymm8fwskdrjhc11fbar4vaywqgwv-qemu-host-cpu-only-for-vm-tests-5.2.0-ga/bin/../var/run/qga.state: Failed to create file “/nix/store/rhsqymm8fwskdrjhc11fbar4vaywqgwv-qemu-host-cpu-only-for-vm-tests-5.2.0-ga/bin/../var/run/qga.state.5HTHZ0”: No such file or directory
```
