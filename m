From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv: mute errors when failing to write env-vars
Date: Tue, 05 Jan 2021 21:25:12 +0000
Message-ID: <108518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108518
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The intention of this change is to mute error messages caused when multiple users use `nix-shell`, but only the first one succeeds to dump their environment variables. All others face a permission denied error like this:

```console
$ nix-shell -p coreutils
bash: /tmp/env-vars: Permission denied

[nix-shell:~]$ 
```

_This might not be the most sensible way to resolve this issue, but the fix was inspired by the irrelevance of the dumping's success, i.e. `|| true`... ;)_

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108518
base-commit: 5748022aa3a4536dd91cfe66a9b582f44f0a06ea
