From: "secondhand-container" <secondhand-container@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dog installs a package which has been dead for at least 12 years
Date: Mon, 17 Apr 2023 21:29:29 +0000
Message-ID: <226719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226719
X-GitHub-Login: secondhand-container
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A clear and concise description of what the bug is.

nixpkgs.dog installs a 12 year old package, even though the most people in todays day and age would expect dogdns to install.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p dog
2. [nix-shell:~]$ dog example.com
3. dog: example.com: No such file or directory

### Expected behavior
1. nix-shell -p dogdns
2. [nix-shell:~]$ dog example.com
3. A example.com. 1h15m02s   REDACTED

### Screenshots
none.

### Additional context

I'm kinda new to the nix community so please be fair if I missed something or misunderstood some concept.

However, I think most users would not expect the old dog(cat replacement) package to install, instead of the dog-dns-client package.

I tried to look up the maintainers / their repository and also could not find anything besides 2 unreachable sites.

Since the package seems dead/unmaintained/unknown i would propose renaming both packages, so (new) users would get the expected package, even without checking out nixpkgs search or running into this confusing case. 

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.4.0, macOS 13.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - channels(viktor): `"darwin, nixpkgs"`
 - channels(root): `""`
 - nixpkgs: `/Users/viktor/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226719
