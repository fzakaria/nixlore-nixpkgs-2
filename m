From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia-docker error: "ldconfig failed with error code: 1: unknown"
Date: Sun, 22 May 2022 05:59:52 +0000
Message-ID: <173953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173953
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
nvidia-docker fails to run any image.
```console
$ sudo -g docker docker run --privileged --gpus all -it --rm hello-world
docker: Error response from daemon: failed to create shim task: OCI runtime create failed: runc create failed: unable to start container process: error during container init: error running hook #0: error running hook: exit status 1, stdout: , stderr: nvidia-container-cli: ldcache error: process /nix/store/aaaa...-glibc-2.34-210-bin/bin/ldconfig failed with error code: 1: unknown.
```
### Steps To Reproduce
1. Set `virtualisation.docker = { enable = true; enableNvidia = true; } in system `configuration.nix`
2. Rebuild and switch to new profile.
3. Ensure plain docker works by running
    `sudo -g docker docker run -it --rm hello-world`
    If not, you may need to set `virtualisation.docker.storageDriver` explicitly, depending on your filesystem setup.
4. Run `sudo -g docker docker run --privileged --gpus all -it --rm hello-world`

### Expected behavior
For docker to run the `hello-world` container in privileged mode with host GPUs exposed.

### Additional context
This appears to be at least partly an upstream bug, going by some issue reports I found.
* ["The newest version of nvidia-docker should resolve these issues with ldconfig not properly setting up the library search path on debian systems before a container gets launched."](https://github.com/NVIDIA/nvidia-docker/issues/1424#issuecomment-1075055022)
* [Same comment as above, but on a different ticket](https://github.com/NVIDIA/nvidia-docker/issues/1399#issuecomment-1075054707)
* [nvidia-container-cli: ldcache error: process /sbin/ldconfig.real failed with error code: 1: unknown NVIDIA/nvidia-container-toolkit#147](https://github.com/NVIDIA/nvidia-container-toolkit/issues/147)

I cannot tell whether the NixOS package/module simply needs to be updated, or whether there is NixOS-specific work that needs to be done in upstream.

### Notify maintainers

- @averelld (author of commit that added the `virtualisation.docker.enableNvidia` option)
- @cpcloud (`nvidia-docker` maintainer)

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.39, NixOS, 22.05 (Quokka), 22.05.20220518.48037fd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(aidan): `"nixpkgs-22.05pre378171.ff691ed9ba2"`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/aidan/.nix-defexpr/channels/nixpkgs`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173953
