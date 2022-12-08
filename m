From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkexec crashes when used in FHS environment
Date: Thu, 08 Dec 2022 01:00:50 +0000
Message-ID: <205082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205082
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
As title says

### Steps To Reproduce
Steps to reproduce the behavior:
1. On VScode, try to save a file that requires privilege elevation to be overwritten or created
2. Accept the "Retry as Sudo" prompt
3. See how it immediately says that use didn't give it privileges.
4. Check journalctl -xe, see how pkexec crashed.

### Expected behavior
Pkexec shouldn't crash, the prompt for password comes up and the file is saved.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
```
Process 34417 (pkexec) of user 1000 dumped core.
                                                
                                                Module /run/wrappers/wrappers.EwsqBaq7vY/pkexec without build-id.
                                                Module /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libc.so.6 with build>
                                                Module linux-vdso.so.1 with build-id eef6a1e35fa922e4d541ad78554bee988fe5d2ed
                                                Module ld-linux-x86-64.so.2 with build-id db50353a26600bb848b9a5541b1506e0a24cb34b
                                                Stack trace of thread 426:
                                                #0  0x00007f560128abc7 __pthread_kill_implementation (/nix/store/4nlgxhb09sdr51nc9hdm8az5b>
                                                #1  0x00007f560123db46 raise (/nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/l>
                                                #2  0x00007f56012284b5 abort (/nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/l>
                                                #3  0x000055b027a8785e n/a (/run/wrappers/wrappers.EwsqBaq7vY/pkexec + 0x185e)
                                                ELF object binary architecture: AMD x86-64

```

### Notify maintainers
@jtojnar 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.10-zen2, NixOS, 23.05 (Stoat), 23.05pre432338.6e51c97f1c8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos"`
 - channels(m911t): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205082
