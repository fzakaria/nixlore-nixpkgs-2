From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-rpi: 4.19.118 -> 5.4.61
Date: Sun, 13 Sep 2020 05:50:38 +0000
Message-ID: <97732.c691618570@nixpkgs.nixlore.dev>
In-Reply-To: <97732@nixpkgs.nixlore.dev>
References: <97732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97732#issuecomment-691618570
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it is, when building for linux_rpi4:

```
error: --- Error --- nix-daemon
hash mismatch in fixed-output derivation '/nix/store/89613sqfcdka4q1s440hnmx30sm4jpvq-source':
  wanted: sha256-u3pKXb3zPsuzHzSnKjOEOM+kWT7wVd5TrJsxNy2sK4E=
  got:    sha256-wIW1xitN7KFRQW26KgtjV4TWFOi1EAWqINFLUWvBQ1g=
```

Hmmm... :thinking: 

That's `0n23q5mm2jyi42m0a45mx0add12pcc5jmfkd858s3v2d5g3bb1f0` in base32.

Ignoring this and continuing:

```
../drivers/pci/controller/pcie-altera.c: In function 'altera_pcie_parse_request_of_pci_ranges':
../drivers/pci/controller/pcie-altera.c:679:8: error: too few arguments to function 'devm_of_pci_get_host_bridge_resources'
  679 |  err = devm_of_pci_get_host_bridge_resources(dev, 0, 0xff,
      |        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from ../drivers/pci/controller/pcie-altera.c:22:
../drivers/pci/controller/../pci.h:638:5: note: declared here
  638 | int devm_of_pci_get_host_bridge_resources(struct device *dev,
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
At top level:
../drivers/pci/controller/pcie-altera.c:673:12: warning: 'altera_pcie_parse_request_of_pci_ranges' defined but not used [-Wunused-function]
  673 | static int altera_pcie_parse_request_of_pci_ranges(struct altera_pcie *pcie)
      |            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[4]: *** [../scripts/Makefile.build:266: drivers/pci/controller/pcie-altera.o] Error 1
make[3]: *** [../scripts/Makefile.build:500: drivers/pci/controller] Error 2
make[2]: *** [../scripts/Makefile.build:500: drivers/pci] Error 2
make[2]: *** Waiting for unfinished jobs....
```

Looks like this does the same thing that branch did back around March! When playing about I had to set `CONFIG_PCIE_ALTERA` to no.

I wonder how you tested this PR to not have this issue. I also wonder how you tested this PR for the hash to not match.

* * *

Looks like the foundation didn't pick one of the commit part of changes they cherry-picked to their 5.4-based NON-MAINLINE kernel.

https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=e634e3e0b790789ee16f4df503ccab13f1169134
