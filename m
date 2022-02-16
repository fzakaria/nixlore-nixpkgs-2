From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iotop: CONFIG_TASK_DELAY_ACCT not enabled in kernel
Date: Wed, 16 Feb 2022 19:40:03 +0000
Message-ID: <160361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160361
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running `iotop` on `Linux t480 5.15.21 #1-NixOS SMP Sat Feb 5 18:21:09 UTC 2022 x86_64 GNU/Linux`, it results in iotop printing the message:
```
CONFIG_TASK_DELAY_ACCT not enabled in kernel, cannot determine SWAPIN and IO %    107 be/4 root        0.00 B/s    0.00 B/s  ?unavailable?  [kstrp]
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Ensure you are running the latest Linux kernel available from Nixpkgs at the time of writing (5.15.21)
2. Grab iotop (`nix-shell -p iotop`)
3. See that it complains about `CONFIG_TASK_DELAY_ACCT` not being available in the kernel.

### Expected behavior
The IO column should have a percentage printed.

### Screenshots
#### Broken
![image](https://user-images.githubusercontent.com/26458780/154341964-e029e52a-d0b7-4d2f-a4d7-d479d93ee9ec.png)
#### Working
![image](https://user-images.githubusercontent.com/26458780/154342726-10f1ddb1-9f65-4f7b-888a-ff8a52784d68.png)

### Notify maintainers

@7c6f434c

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
user: matthew ~ 
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.21, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0pre20220127_558c4ee`
 - channels(root): `""`
 - channels(matthew): `""`
 - nixpkgs: `/nix/store/zwbw7dknw89ai257hicmwv8lhid3qb62-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160361
