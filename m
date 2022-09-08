From: "simendsjo" <simendsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: JetBrain products cannot start -- "The IDE cannot execute a test script in the directory"
Date: Thu, 08 Sep 2022 11:53:31 +0000
Message-ID: <190316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190316
X-GitHub-Login: simendsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
JetBrain products cannot run on Guix System. I don't know the root cause, but I've identified a potential problem.
As part of the startup, the products creates a temporary file, and assumingly tries to execute this.

The generated file looks like
```
#!/bin/sh
exit 0
```
On my system, `/bin/sh` links to a bash in guix: `/gnu/store/d99ykvj3axzzidygsmdmzxah4lvxd6hw-bash-5.1.8/bin/sh`.

The file is created executable by my user, and I'm able to execute the script.

The error message:
```
Invalid Temp Directory
The IDE cannot execute a test script in the directory.
Possible reason: the partition is mounted with 'no exec' option.

If you have modified the 'idea.system.path' property, please make sure it is correct,
otherwise, please re-install the IDE.

-----
Location: /home/simendsjo/.cache/JetBrains/Rider2022.2/tmp
java.io.IOException: Unexpected exit value: 1
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Use Guix System
2. Install jetbrains.rider or jetbrains.datagrip through nix (the ones I tested)
3. Run program

### Expected behavior
A clear and concise description of what you expected to happen.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.5, Guix System, noversion, nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(simendsjo): `"nixpkgs"`
 - channels(root): `""`
 - nixpkgs: `/home/simendsjo/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190316
