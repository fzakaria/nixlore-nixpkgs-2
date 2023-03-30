From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: albatross: exec: java: not found
Date: Thu, 30 Mar 2023 15:39:04 +0000
Message-ID: <223923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223923
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The TeXlive distribution comes with a tool called [`albatross`](https://gitlab.com/islandoftex/albatross), but it requires Java and does not build out of the box.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install texlive (I have `unstable.texlive.combined.scheme-full` in my `systemPackages`)
2. Run `albatross`

It prints 
```
~ $ albatross
/nix/store/2xdwjvk1v0k52avjx04ywpqzq2afyifa-texlive-albatross-0.4.0/scripts/albatross/albatross.sh: line 17: exec: java: not found
```

### Expected behavior

The tool should start :-)

### Additional context

I tried to run it in `nix-shell -p jdk`, but now I got

```
~ $ nix-shell -p jdk
~ $ albatross
Error: Unable to access jarfile
```

### Notify maintainers

Maybe @veprbl @lovek323 @raskin @jwiegley

### Metadata

```console
~ $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.8, NixOS, 22.11 (Raccoon), 22.11.20230127.cc4bb87`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `""`
 - channels(jojo): `""`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223923
