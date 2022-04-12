From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: initrd secrets not present on kexec
Date: Tue, 12 Apr 2022 06:02:01 +0000
Message-ID: <168362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168362
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Using grub2 to unlock my luks encrypted volume, I also use a keyfile placed inside the initrd to avoid having to type the password twice on boot. However, when running a cycling the machine with kexec, the kernel cannot find the keyfile and falls back to password.

### Steps To Reproduce
Steps to reproduce the behavior:
1. setup a keyfile for your luks encrypted volume and include in in the initrd like so: `boot.initrd.secrets."keyfile.bin" = "/path/to/keyfile.bin";`
2. ensure boot works properly with this keyfile in place with: `boot.initrd.luks.devices.<your-device>.keyfile = "keyfile.bin";`
3. run a test boot to ensure this is working as expected
4. now from a live system, run `systemctl start prepare-kexec`, and then `systemctl kexec`
5. Notice how the kernel can not now find the keyfile and will either fail completely or fall back to password depending on how it is configured

### Expected behavior
Since kexec should presumably load the same initrd as the bootloader, I'm a bit surprised by this behavior and I'd expect the secrets to be present in either case

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.32, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
/cc based on git-blame of kexec module:
@shlevy @lheckemann

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168362
