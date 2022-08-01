From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hibernation resume fails when Nixos upgraded from 20.09 to 22.05
Date: Mon, 01 Aug 2022 14:23:53 +0000
Message-ID: <184568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184568
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After upgrading from Nixos 20.09 to 22.05, after hibernation (via `systemctl hibernate`) the computer no longer successfully resumes. Instead just a blank screen is displayed.

Output of `journalctl -o short-precise -k -b -1`

Ends with the following
```
...
Aug 01 14:29:04.416005 blueberry kernel: PM: Image not found (code -16)
Aug 01 14:29:04.416907 blueberry kernel: PM: hibernation entry
```

### Additional context

I also tried changing the Linux kernel to  5.10, and 5.4 which resulted in the same behavior. If I boot into the old 20.09 generation I can hibernate successfully.

From what I can find, there should be a `resume` kernel parameter but this is not present (on both 20.09 + 22.05) according to :
```
cat /proc/cmdline
BOOT_IMAGE=(hd3,gpt4)/nix/store/cjg8zbcb3r8azrb62j7npv1qn7hfwk2w-linux-5.4.207/bzImage init=/nix/store/78h8dnqyqch905whvx945sg53zcmj6ss-nixos-system-blueberry-22.05.2019.d9536b9b1e3/init loglevel=4
```
### Hardware

Ryzen 5600x
Asus  B550M S2H
Nvidia GT 1030

### Metadata

```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.207, NixOS, 22.05 (Quokka), 22.05.2019.d9536b9b1e3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05.2019.d9536b9b1e3, nixos2003-20.03, nixos2009-20.09, unstable"`
 - channels(chris): `"nixos-22.05.2019.d9536b9b1e3, nixos-2003-20.03.3330.1db42b7fe38, nixos-2111-21.11.337971.a1fe662eb26, nixos-latest-2003-20.03.3330.1db42b7fe38, nixos2003-20.03, nixos2009-20.09.4407.1c1f5649bb9, unstable2-22.11pre394485.8f73de28e63"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/184568
