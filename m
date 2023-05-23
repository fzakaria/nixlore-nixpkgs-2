From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: csslint: Broken executable (shebang assumes nodejs is in PATH)
Date: Tue, 23 May 2023 16:35:56 +0000
Message-ID: <233644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233644
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`csslint` fails to run in a client environment, due to its shebang invoking `/usr/bin/env node`.

### Steps To Reproduce
```console
$ nix-shell -p csslint --run csslint
/tmp/nix-shell-3889227-0/rc: line 3: /nix/store/917igxxqv37mrsjl8i63kfi3vhy8j5nw-csslint-0.10.0/bin/csslint: Permission denied

$ head -n1 /nix/store/917igxxqv37mrsjl8i63kfi3vhy8j5nw-csslint-0.10.0/bin/csslint
#!/usr/bin/env node
```

### Expected behavior
`csslint` should work in any environment.


### Additional context
`csslint` seems to be an out-of-date duplicate of `nodePackages.csslint`.

### Notify maintainers

@cillianderoiste

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.21, NixOS, 23.05 (Stoat), 23.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `""`
 - nixpkgs: `/run/current-system/config/3rd-party/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/233644
