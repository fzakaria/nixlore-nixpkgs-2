From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia-docker fails when intel-driver is used for xserver because libnvidia-ml.so.1 is not found
Date: Mon, 26 Jul 2021 20:09:05 +0000
Message-ID: <131608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131608
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I prefer to run linux/xserver with my integrated Intel GPU and only activate the Nvidia GPU for GPGPU computation tasks. This works fine, except when I try to run within docker:

Running `nvidia-docker run --gpus all <image> ` fails with error message.
```
docker: Error response from daemon: OCI runtime create failed: container_linux.go:370: starting container process caused: process_linux.go:459: container init caused: Running hook #0:: error running hook: exit status 1, stdout: , stderr: nvidia-container-cli: initialization error: driver error: failed to process request: unknown.
ERRO[0000] error waiting for container: context canceled
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install nvidia drivers and nvidia-docker and use intel driver for graphical stuff
  ```
  services.xserver.videoDrivers = [ "intel" ];  # modesetting didn't help
  hardware.nvidiaOptimus.disable = true;
  boot.blacklistedKernelModules = [ "nouveau" "nvidia" ];  # bbswitch
  environment.systemPackages = [ pkgs.linuxPackages.nvidia_x11 ];
  virtualisation.docker.enable = true;
  virtualisation.docker.enableNvidia = true;
  hardware.opengl.driSupport32Bit = true;
  ```
2. Verify `nvidia-smi` works on the host
3. Run nvidia-docker run --gpus all hello-world

### Expected behavior

Docker container executes without errors.

### Additional context

- When running `nvidia-container-cli -k -d /dev/tty info` to get debugging information, the following error appears: **could not start driver service: load library failed: libnvidia-ml.so.1: cannot open shared object file: no such file or directory**
- I enabled debugging in nvidia-docker by editiong config.toml (as described for example here https://github.com/NVIDIA/nvidia-container-toolkit/issues/183). The same error (missing libnvidia-ml.so.1) appears in the debug-log-file.
  - This error persists, even when manually adding the library like so `LD_LIBRARY_PATH=/nix/store/1xc59wwa5l3sqhwm0399f0dax1csgmma-nvidia-x11-460.73.01-5.10.50/lib/ nvidia-docker run --gpus all hello-world`
  - In contrast, adding the library manually to the nvidia-container-cli command, **does** rescue the call: `LD_LIBRARY_PATH=/nix/store/1xc59wwa5l3sqhwm0399f0dax1csgmma-nvidia-x11-460.73.01-5.10.50/lib/ nvidia-container-cli -k -d /dev/tty info` runs without errors.
- nvidia-smi works well on the host, listing my GPU and the following versions: `| NVIDIA-SMI 460.73.01    Driver Version: 460.73.01    CUDA Version: 11.2     |`
- `nixpkgs/pkgs/applications/virtualization/libnvidia-container/default.nix` uses version 450.57 for nvidia-modprobe, however my nvidia-driver (nvidia-smi) shows version 460.73.01. Might this be an issue?
- A comment in `nixpkgs/pkgs/applications/virtualization/libnvidia-container/default.nix` states the following:
>     # locations of nvidia-driver libraries are not resolved via ldconfig which
>     # doesn't get used on NixOS. Additional support binaries like nvidia-smi
>     # are not resolved via the environment PATH but via the derivation output
>     # path.
  which seems to be related to my issue. The patch-script (`Projects/nixpkgs/pkgs/applications/virtualization/libnvidia-container/libnvc-ldconfig-and-path-fixes.patch`) associated with the comment changes some paths to look for libraries, however these paths do not contain nvidia libraries on my system.

### Notify maintainers

@cpcloud might have more insights?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[I] moritz@moxps ~> nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/wzach25vwapl3sa6f7gylqank3jhhsin-bash-interactive-4.4-p23-dev
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.50, NixOS, 21.05.20210721.63ee5cd (Okapi)`
 - multi-user?: `yes`
```
Note: nix-info does not terminate after printing these three lines. It is frozen..

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131608
