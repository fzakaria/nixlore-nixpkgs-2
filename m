From: "bandithedoge" <bandithedoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nim: downloading packages.json with nimble fails with "Illegal storage access"
Date: Thu, 16 Dec 2021 16:05:32 +0000
Message-ID: <150982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150982
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trying to build any Nim package that has dependencies outside of Nix fails with `SIGBUS: Illegal storage access. (Attempt to read from nil?)`

```console
❯ nimble build
  Verifying dependencies for nix@0.1.0
    Prompt: No local packages.json found, download it from internet? [y/N]
    Answer: y
Downloading Official package list
SIGBUS: Illegal storage access. (Attempt to read from nil?)
fish: Job 1, 'nimble build' terminated by signal SIGBUS (Misaligned address error)
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nimble init`
2. Add a dependency to the `.nimble` file
3. `nimble build`

### Expected behavior
`package.json` gets downloaded and the package is built.

### Notify maintainers
@ehmry

### Metadata

```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(bandithedoge): `"darwin, home-manager"`
 - channels(root): `"nixpkgs-21.11pre330454.9cae36cff14"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

Maintainer information:
```yaml
attribute:
	- nim
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150982
