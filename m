From: "peeley" <peeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `kcc` crashes on startup
Date: Thu, 02 Mar 2023 05:46:30 +0000
Message-ID: <219115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219115
X-GitHub-Login: peeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running `kcc`, the app crashes on startup.

### Steps To Reproduce
Run the following command:
```
$ nix run nixpkgs#kcc
Traceback (most recent call last):
  File "/nix/store/379si5h2hvn2rm759v9bdgahhg7rh9wb-kcc-5.6.1/bin/.kcc-wrapped", line 9, in <module>
    sys.exit(start())
  File "/nix/store/379si5h2hvn2rm759v9bdgahhg7rh9wb-kcc-5.6.1/lib/python3.10/site-packages/kindlecomicconverter/startup.py", line 28, in start
    dependencyCheck(3)
  File "/nix/store/379si5h2hvn2rm759v9bdgahhg7rh9wb-kcc-5.6.1/lib/python3.10/site-packages/kindlecomicconverter/shared.py", line 121, in dependencyCheck
    if StrictVersion('1.2.1') > StrictVersion(slugifyVersion):
  File "/nix/store/abax98471z8fshv4b9p46bkh3lxmpy0z-python3-3.10.9/lib/python3.10/distutils/version.py", line 40, in __init__
    self.parse(vstring)
  File "/nix/store/abax98471z8fshv4b9p46bkh3lxmpy0z-python3-3.10.9/lib/python3.10/distutils/version.py", line 135, in parse
    match = self.version_re.match(vstring)
TypeError: expected string or bytes-like object
```
### Expected behavior
`kcc` should start as expected

### Notify maintainers

@dawidsowa

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.6, NixOS, 22.11 (Raccoon), 22.11.20221101.ef2f213`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos-22.05pre376605.f419dc5763c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219115
