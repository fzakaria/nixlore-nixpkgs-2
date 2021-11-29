From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix Shell returns arm64 processor architecture on M1 Mac
Date: Mon, 29 Nov 2021 17:46:47 +0000
Message-ID: <147914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147914
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I've discovered that the results of `uname -p` are different in Nix shell compared to all other shells:
```
[nix-shell:~]$ uname -p
arm64
[nix-shell:~]$ uname -m
arm64
```
I do not know if this behavior is not causing other issues in other places.

### Steps To Reproduce

1. Run Nix on 5th Gen Mac Mini with Apple Silicon M1 CPU
2. Open `nix-shell` of any kind
3. Check output of `uname -p`

### Expected behavior
I'm not 100% sure if the correct behavior is to show `arm` when `uname -p` is called, but this is what other shells do:

| Env | `uname -p` | `uname -m` |
|-|-|-|
| `/bin/bash` | `arm` | `arm64` |
| `/bin/zsh` | `arm` | `arm64` |
| `/opt/homebrew/bin/zsh` | `arm` | `arm64` |
| `nix-shell` | `arm64` | `arm64` |

### Additional context
Discovered while trying to resolve build issues with [SQLCipher](https://github.com/sqlcipher/sqlcipher) for our application in https://github.com/status-im/status-react/issues/12799.
This is causing a build failure for SQLCipher because the `configure` script expects `arm` instead of `arm64`.
I have already opened an issue for that: https://github.com/sqlcipher/sqlcipher/issues/413 

### Notify maintainers
Not sure who...

### Metadata
```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 20.6.0, macOS 11.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.16`
 - channels(jenkins): `"nixpkgs-21.11pre333180.98747f27ecf"`
 - nixpkgs: `/Users/jenkins/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147914
