From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: github-cli writes absoloute executable store path to gitconfig
Date: Sun, 17 Apr 2022 22:01:08 +0000
Message-ID: <169115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169115
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Using `gh` to authenticate and pull via HTTPS installs credential helpers
containing absoloute `/nix/store/.../bin/gh` in my `~/.gitconfig`:
```console
[credential "https://github.com"]
	helper = 
	helper = !/nix/store/0zbc2qcqiy332bd25y2cmj3mwv0gzdhv-gh-2.6.0/bin/gh auth git-credential
[credential "https://gist.github.com"]
	helper = 
	helper = !/nix/store/0zbc2qcqiy332bd25y2cmj3mwv0gzdhv-gh-2.6.0/bin/gh auth git-credential
```

This will work until I garbage collect version 2.6.0.
```console
(set -x; readlink `which gh`)
++ which gh
+ readlink /run/current-system/sw/bin/gh
/nix/store/ib0k4ghxrxrrb34wfxxwinp3rzp3z175-gh-2.7.0/bin/gh
```

### Steps To Reproduce
1. Run `$ gh auth login` and successfully login (via HTTPS)

### Expected behavior
Store paths must not be used, instead `PATH` lookup or perhaps some "constant"
absoloute path should be used.

### Notify maintainers
@zowoq

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.32, NixOS, 22.05 (Quokka), 22.05pre368234.fd364d26885`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos"`
 - channels(kn): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169115
