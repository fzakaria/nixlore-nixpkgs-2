From: "BeneSim" <BeneSim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs/development/node-packages/generate.sh fails because of quicktype
Date: Tue, 17 Jan 2023 19:33:33 +0000
Message-ID: <211268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211268
X-GitHub-Login: BeneSim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. run `pkgs/development/node-packages/generate.sh`

Alternatively just run:
`"$(nix-build . -A nodePackages.node2nix)"/bin/node2nix -i <(echo '["quicktype"]')`
in a bash shell within nixpkgs.

### Build log
relevant part:
```
...
http 200 https://registry.npmjs.org/base64-js
info attempt registry request try #1 at 7:56:26 PM
http request GET https://registry.npmjs.org/unicode-trie
http 200 https://registry.npmjs.org/unicode-trie
info attempt registry request try #1 at 7:56:26 PM
http request GET https://registry.npmjs.org/pako
http 200 https://registry.npmjs.org/pako
info attempt registry request try #1 at 7:56:26 PM
http request GET https://registry.npmjs.org/tiny-inflate
http 200 https://registry.npmjs.org/tiny-inflate
fetching local directory: ../quicktype-core from quicktype/quicktype-graphql-input
Error: ENOENT: no such file or directory, open '/home/username/path/to/nixpkgs/pkgs/development/node-packages/quicktype/quicktype-core/package.json'
```
### Additional context
Seems to be related to the upstream package, haven't dug into it yet though.

### Notify maintainers
@SuperSandro2000

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.3, NixOS, 22.11 (Raccoon), 22.11.1629.2f9fd351ec3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.11"`
 - channels(bisbarn): `"nixpkgs-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211268
