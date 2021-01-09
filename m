From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/22] nvidia-docker/podman: refactor nvidia container runtime support
Date: Sat, 09 Jan 2021 15:05:02 +0000
Message-ID: <108862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108862
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The motivation for this change was:

* Shared packaging code between docker, podman, and nvidia container runtime related packages
* Allow multiple container runtimes to have GPU support enabled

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

Additionally, I've tested both docker and podman with the nvidia container runtime in the following ways on a machine with an NVidia RTX 2080 Super:

1. docker: `nvidia-smi` using the `--runtime nvidia` flag
   ```
   docker run --runtime nvidia --rm nvidia/cuda nvidia-smi --list-gpus
   GPU 0: GeForce RTX 2080 SUPER (UUID: GPU-16efc9cd-6886-5c12-52f8-2bef887747d9)
   ```
1. docker: `nvidia-smi` using the `--gpus all` flag
   ```
   docker run --gpus all --rm nvidia/cuda nvidia-smi --list-gpus
   GPU 0: GeForce RTX 2080 SUPER (UUID: GPU-16efc9cd-6886-5c12-52f8-2bef887747d9)
   ```
1. docker: TensorFlow `list_physical_devices` using the `--runtime nvidia` flag
   ```
   docker run -e TF_CPP_MIN_LOG_LEVEL=1 -e LD_LIBRARY_PATH=/usr/lib/x86_64-linux-gnu --runtime nvidia --rm tensorflow/tensorflow:latest-gpu python -c 'import tensorflow as tf; print(tf.config.list_physical_devices("GPU"))'
   [PhysicalDevice(name='/physical_device:GPU:0', device_type='GPU')]
   ```
1. docker: TensorFlow `list_physical_devices` using the `--gpus all` flag
   ```
   docker run -e TF_CPP_MIN_LOG_LEVEL=1 -e LD_LIBRARY_PATH=/usr/lib/x86_64-linux-gnu --gpus all --rm tensorflow/tensorflow:latest-gpu python -c 'import tensorflow as tf; print(tf.config.list_physical_devices("GPU"))'
   [PhysicalDevice(name='/physical_device:GPU:0', device_type='GPU')]
   ```
1. podman: `nvidia-smi` using the `--runtime nvidia` flag
   ```
   podman run --runtime nvidia --rm nvidia/cuda nvidia-smi --list-gpus
   GPU 0: GeForce RTX 2080 SUPER (UUID: GPU-16efc9cd-6886-5c12-52f8-2bef887747d9)
   ```
1. podman: TensorFlow `list_physical_devices` using the `--runtime nvidia` flag
   ```
   podman run -e TF_CPP_MIN_LOG_LEVEL=1 -e LD_LIBRARY_PATH=/usr/lib/x86_64-linux-gnu --runtime nvidia --rm tensorflow/tensorflow:latest-gpu python -c 'import tensorflow as tf; print(tf.config.list_physical_devices("GPU"))'
   [PhysicalDevice(name='/physical_device:GPU:0', device_type='GPU')]
   ```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108862
base-commit: f3c1e795bb05bbbd05eefbf4e9c21a741785d8d7
