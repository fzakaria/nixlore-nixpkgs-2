From: "zaphar" <zaphar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs podman and qemu on darwin don't play well together
Date: Sun, 17 Apr 2022 22:37:26 +0000
Message-ID: <169118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169118
X-GitHub-Login: zaphar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On darwin `podman machine` requires qemu to be installed. It also assumes that qemu has either been installed from source or via brew. This results in error messages where podman can't find the edk2 file.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install both podman and qemu using nix.
2. run `podman machine init test`
3. run `podman machine start test`

### Expected behavior
To see a successfully started virtual machine. Instead you will see the following:

```sh
$> podman machine init test                                                                                                                                                                                                                 ~
Extracting compressed file
Image resized.
Machine init complete
To start your machine run:

	podman machine start test
$> podman machine start test                                                                                                                                                                                                                ~
Starting machine "test"
INFO[0000] waiting for clients...
INFO[0000] new connection from  to /var/folders/z4/0zhrndk13bxd8jdrz_51h75c0000gn/T/podman/qemu_test.sock
Waiting for VM ...
qemu-system-aarch64: -drive file=edk2-aarch64-code.fd,if=pflash,format=raw,readonly=on: Could not open 'edk2-aarch64-code.fd': No such file or directory
Error: dial unix /var/folders/z4/0zhrndk13bxd8jdrz_51h75c0000gn/T/podman/test_ready.sock: connect: connection refused
ERRO[0003] cannot receive packets from , disconnecting: cannot read size from socket: EOF
```


### Additional context

For context the issue in podman appears to be this: https://github.com/containers/podman/blob/main/pkg/machine/qemu/options_darwin_arm64.go#L47 . It would be possible to work around this by modifying by modifying the appropriate machine configuration in `~/.config/containers/podman/machine/qemu/${name}.json` but that would require there to be a known good location for the edk2 file to live and right now it's only in the store path for qemu and that can change over time. Ideally the quemu `share` path would be put in the profile and podman would be patched to search the current nixos profile path for qemu instead.

As it is if you want to use podman and qemu on darwin then qemu can't be installed via nix it would have to installed via brew intead.

### Notify maintainers
@zowoq @marsam 

### Metadata
```sh
nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                                                ~
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.3.0, macOS 12.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixpkgs"`
 - channels(zaphar): `"darwin"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169118
