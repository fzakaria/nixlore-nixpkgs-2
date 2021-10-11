From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: swtpm not in PATH for libvirtd
Date: Mon, 11 Oct 2021 02:51:05 +0000
Message-ID: <141224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141224
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Because `swtpm` is not in the PATH for the libvirtd service, an emulated TPM can't be added.

### Steps To Reproduce
Steps to reproduce the behavior:

1.  Have a vm in libvirt
2. Add an emulated TPM
3. `virsh start VMNAME`
the following error is printed:
```
error: Failed to start domain 'VMNAME'
error: Unable to find 'swtpm' binary in $PATH: No such file or directory
```

### Expected behavior
`swtpm` functions properly to provide an emulated TPM

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I followed up on this by manually changing the systemd service as follows:
```nix
 systemd.services.libvirtd.path = [pkgs.swtpm];
 ```
after restarting the service and repeating the above steps, the error is:
```
error: Failed to start domain 'VMNAME'
error: internal error: Could not run '/nix/store/m6b06820h9p5cjmyf2khw52kmfp5bvia-swtpm-0.5.2/bin/swtpm_setup'. exitstatus: 1; Check error log '/var/log/swtpm/libvirt/qemu/VMNAME-swtpm.log' for details.
```
In that log, we find:
```
Could not open lockfile /nix/store/m6b06820h9p5cjmyf2khw52kmfp5bvia-swtpm-0.5.2/var/lib/swtpm-localca/.lock.swtpm-localca: [Errno 30] Read-only file system: '/nix/store/m6b06820h9p5cjmyf2khw52kmfp5bvia-swtpm-0.5.2/var/lib/swtpm-localca/.lock.swtpm-localca'
Error creating local CA's signing key and cert.
```
which seems to be a symptom of this in `${pkgs.swtpm}/etc/swtpm-localca.conf`
```
statedir = /nix/store/m6b06820h9p5cjmyf2khw52kmfp5bvia-swtpm-0.5.2/var/lib/swtpm-localca
signingkey = /nix/store/m6b06820h9p5cjmyf2khw52kmfp5bvia-swtpm-0.5.2/var/lib/swtpm-localca/signkey.pem
issuercert = /nix/store/m6b06820h9p5cjmyf2khw52kmfp5bvia-swtpm-0.5.2/var/lib/swtpm-localca/issuercert.pem
certserial = /nix/store/m6b06820h9p5cjmyf2khw52kmfp5bvia-swtpm-0.5.2/var/lib/swtpm-localca/certserial
```
It seems this is a state directory, which probably shouldn't refer to the nix store. Perhaps an overzealous string replacement in the derivation?
I tried using `swtpm` in `nixpkgs-unstable` just to see if the update fixed it, but it seems 

It seems to me this would be 2 fixes:
* Add `swtpm` to the PATH for libvirtd's service, or add an option that does so,  along with adding `swtpm` to the system environment.
* Fix the state directory problem in `swtpm`'s config files

### Notify maintainers
libvirt module:
@sternenseemann 
@Kranzes 
(there's a lot of committers here, not really sure who to ping)
swtpm:
@baloo 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.67, NixOS, 21.05.3751.0c106b8ef3a (Okapi)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.15`
 - channels(jade): `""`
 - channels(root): `"nixos-21.05.3751.0c106b8ef3a, nixpkgs-unstable-21.11pre317548.e0ce3c683ae"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141224
