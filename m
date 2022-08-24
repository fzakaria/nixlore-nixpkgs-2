From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bash not found when running nextflow project in NixOs
Date: Wed, 24 Aug 2022 20:58:44 +0000
Message-ID: <188221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188221
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Nextflow expects /bin/bash to exists when running projects. This is fixed by
```ln -s /run/current-system/sw/bin/bash /bin/bash``` as mentionned in nextflow-io/nextflow#1598.

Should it be part of the nix package ?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Put the following in `main.nf`
```
 process BWA {
     output:
        stdout 
     """
     echo "test"
     """
 }

 workflow {
=    BWA | view
 }
```
2. `nextflow run main.f`

### Expected behavior
A normal execution.

### Screenshots

### Additional context
Error message
```Error executing process > 'BWA'

Caused by:
  Cannot run program "/bin/bash" (in directory "/home/alex/code/bisonex/work/85/f38efc28549cd640297afdeb3f5704"): error=2, No such file or directory

Command executed:

  echo "lol"

Command exit status:
   -
```
### Notify maintainers
@Etjean

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.16.3-microsoft-standard-WSL2, NixOS, 22.11 (Raccoon), 22.11pre401467.8ea014acc33`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"home-manager, nixos-22.11pre401467.8ea014acc33"`
 - channels(nixos): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188221
