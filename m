From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nomad: add optional nvml support
Date: Wed, 16 Dec 2020 14:22:11 +0000
Message-ID: <107030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107030
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The rationale for this change is to support GPU device resources in Nomad to inform its scheduler.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Using this test configuration:
```
❯ bat -p client.hcl
data_dir = "/var/lib/nomad"

plugin "nvidia-gpu" {
  config {
    enabled = true
  }
}

client {
  enabled = true
}

server {
  enabled = true
  bootstrap_expect = 1
}
```
then running:
```
❯ sudo ./result/bin/nomad agent -dev -config=./client.hcl
```
we see that indeed the plugin is discovered:
```
==> Nomad agent started! Log data will stream in below:

    2020-12-16T09:19:50.330-0500 [WARN]  agent.plugin_loader: skipping external plugins since plugin_dir doesn't exist: plugin_dir=/var/lib/nomad/plugins
    2020-12-16T09:19:50.331-0500 [DEBUG] agent.plugin_loader.docker: using client connection initialized from environment: plugin_dir=/var/lib/nomad/plugins
    2020-12-16T09:19:50.331-0500 [DEBUG] agent.plugin_loader.docker: using client connection initialized from environment: plugin_dir=/var/lib/nomad/plugins
    2020-12-16T09:19:50.331-0500 [INFO]  agent: detected plugin: name=docker type=driver plugin_version=0.1.0
    2020-12-16T09:19:50.331-0500 [INFO]  agent: detected plugin: name=mock_driver type=driver plugin_version=0.1.0
    2020-12-16T09:19:50.331-0500 [INFO]  agent: detected plugin: name=raw_exec type=driver plugin_version=0.1.0
    2020-12-16T09:19:50.331-0500 [INFO]  agent: detected plugin: name=exec type=driver plugin_version=0.1.0
    2020-12-16T09:19:50.331-0500 [INFO]  agent: detected plugin: name=qemu type=driver plugin_version=0.1.0
    2020-12-16T09:19:50.331-0500 [INFO]  agent: detected plugin: name=java type=driver plugin_version=0.1.0
    2020-12-16T09:19:50.331-0500 [INFO]  agent: detected plugin: name=nvidia-gpu type=device plugin_version=0.1.0
```
Running the examples [here](https://www.nomadproject.io/docs/devices/nvidia#examples) locally:

Looking at the basics:
```
❯ ./result/bin/nomad node status f83f7c5d
...

Device Resource Utilization
nvidia/gpu/GeForce RTX 2080 SUPER[GPU-16efc9cd-6886-5c12-52f8-2bef887747d9]  0 / 7979 MiB

...
```
More detailed info:
```
❯ ./result/bin/nomad node status -stats f83f7c5d
...

Device Stats
Device              = nvidia/gpu/GeForce RTX 2080 SUPER[GPU-16efc9cd-6886-5c12-52f8-2bef887747d9]
BAR1 buffer state   = 2 / 256 MiB
Decoder utilization = 0 %
ECC L1 errors       = N/A
ECC L2 errors       = N/A
ECC memory errors   = N/A
Encoder utilization = 0 %
GPU utilization     = 0 %
Memory state        = 0 / 7979 MiB
Memory utilization  = 0 %
Power usage         = 23 / 250 W
Temperature         = 38 C

...
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107030
base-commit: f5944b74e670cac2746edaee609c9f31d816bcbd
