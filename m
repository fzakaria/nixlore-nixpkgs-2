From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: agda, nixos/tests/agda: LLVM error on aarch64-linux
Date: Wed, 03 Feb 2021 12:26:23 +0000
Message-ID: <111738.c772470741@nixpkgs.nixlore.dev>
In-Reply-To: <111738@nixpkgs.nixlore.dev>
References: <111738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111738#issuecomment-772470741
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With adisbladis' help I did the following:

* Add `boot.binfmt.emulatedSystems = [ "aarch64-linux" ];` to my host system
* `nix-build nixos/tests/agda.nix --option system aarch64-linux`

I then get:
```
$ nix-build nixos/tests/agda.nix --option system aarch64-linux --sandbox
these derivations will be built:
  /nix/store/2bfx002wcaizj49pc70nb63qr13klpwi-vm-test-run-agda.drv
building '/nix/store/2bfx002wcaizj49pc70nb63qr13klpwi-vm-test-run-agda.drv'...
starting VDE switch for network 1
running the VM test script
machine: must succeed: touch TestEmpty.agda
machine: waiting for the VM to finish booting
machine: starting vm
machine # Formatting '/build/vm-state-machine/machine.qcow2', fmt=qcow2 cluster_size=65536 extended_l2=off compression_type=zlib size=536870912 lazy_refcounts=off refcount_bits=16
machine # kvm version too old
machine # qemu-system-aarch64: failed to initialize kvm: Function not implemented
machine: QEMU running (pid 28)
machine: connected to guest root shell
machine: (connecting took 0.00 seconds)
(0.65 seconds)
error:
Traceback (most recent call last):
  File "/nix/store/avlkddzkp0q51w6rys4wkwcw5cc80b30-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 897, in run_tests
    exec(tests, globals())
  File "<string>", line 1, in <module>
  File "<string>", line 2, in <module>
  File "/nix/store/avlkddzkp0q51w6rys4wkwcw5cc80b30-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 419, in succeed
    (status, out) = self.execute(command)
  File "/nix/store/avlkddzkp0q51w6rys4wkwcw5cc80b30-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 400, in execute
    self.shell.send(out_command.encode())
BrokenPipeError: [Errno 32] Broken pipe
cleaning up
killing machine (pid 28)
(0.00 seconds)
builder for '/nix/store/2bfx002wcaizj49pc70nb63qr13klpwi-vm-test-run-agda.drv' failed with exit code 1
error: build of '/nix/store/2bfx002wcaizj49pc70nb63qr13klpwi-vm-test-run-agda.drv' failed
```
