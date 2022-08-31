From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix installer updates shell profiles for the wrong user
Date: Wed, 31 Aug 2022 00:25:57 +0000
Message-ID: <189043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189043
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running the multi-user installer, everything proceeds without issue with the exception of the following warning:
```
warning: $HOME ('/home/sam.ainsworth') is not owned by you, falling back to the one defined in the 'passwd' file ('/root')
```
This is incorrect, however:
```
sam.ainsworth@cs-satze7x4cv-gpu-1661895675:~$ whoami
sam.ainsworth
sam.ainsworth@cs-satze7x4cv-gpu-1661895675:~$ echo $HOME
/home/sam.ainsworth
sam.ainsworth@cs-satze7x4cv-gpu-1661895675:~$ ls -al /home
total 20
drwxr-xr-x  5 root          root          4096 Aug 23 14:57 .
drwxr-xr-x 24 root          root          4096 Aug 30 17:19 ..
drwx--x--- 13 root          root          4096 Aug 30 17:18 docker
drwxr-xr-x 12 sam.ainsworth sam.ainsworth 4096 Aug 30 16:51 sam.ainsworth
drwx------  3 root          root          4096 Aug 23 14:57 ubuntu
```
### Steps To Reproduce
Steps to reproduce the behavior:
```
    curl -L https://nixos.org/nix/install > /tmp/install-nix.sh
    # This is the hash at the time of writing (2022-08-30)
    { echo "df7446dab00d10117074f3bebb817d48  /tmp/install-nix.sh" | md5sum --check -; } && { yes | sh /tmp/install-nix.sh --daemon; }
```
### Expected behavior
The installer to set up shell profiles for the correct user.

### Screenshots
n/a

### Additional context
n/a

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-1086-gcp, Ubuntu, 18.04.6 LTS (Bionic Beaver), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
~(can't figure out how to resolve https://github.com/NixOS/nix/issues/3435 yet. may need to do a complete reinstall.)~

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189043
