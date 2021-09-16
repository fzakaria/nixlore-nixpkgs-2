From: "ratorx" <ratorx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix develop fails with json parse exception
Date: Thu, 16 Sep 2021 13:47:44 +0000
Message-ID: <138145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138145
X-GitHub-Login: ratorx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
nix develop fails with `json.exception.parse_error.101`

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix develop github:NixOS/nixpkgs#nix-info`

### Expected behavior
It does not fail

### Additional context
Exact error:
```
error: [json.exception.parse_error.101] parse error at line 55, column 178: syntax error while parsing value - invalid string: ill-formed UTF-8 byte; last read: '" \n    local fn=\"$1\";\n    local fd;\n    local magic;\n    exec {fd}< \"$fn\";\n    read -r -n 4 -u \"$fd\" magic;\n    exec {fd}>&-;\n    if [[ \"$magic\" = '�'
```
I took a look at the generated /nix/store path and the issue seems to be the `isMachO` function which uses some non UTF-8 characters for the detection. The JSON parser rejects that because it's not valid UTF-8.

### Notify maintainers
Fairly sure this affects all packages, but since nix flakes are experimental, not sure who the maintainer would be.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.3-arch1-1, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210908_3c56f62`
 - channels(root): `"nixpkgs-21.11pre314682.65b70fbe4c3"`
 - channels(reeto): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138145
