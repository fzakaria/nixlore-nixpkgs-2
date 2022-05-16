From: "babbaj" <babbaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mono fails to build on aarch64-darwin
Date: Mon, 16 May 2022 01:38:17 +0000
Message-ID: <173216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173216
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build mono on aarch64-darwin

### Build log
https://gist.github.com/babbaj/d1e86b0dd4bbb16664cfdc4f094518f1

### Additional context
This is blocking any package made with `buildDotnetModule` from building with dotnet 6.
relevant code: https://github.com/mono/mono/blob/5d2e3bc3b3c8184d35b2f7801e88d96470d367c4/mcs/build/profiles/build.make#L92

### Notify maintainers

@thoughtpolice @obadz @vrthra

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
@soybook:~ ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.4.0, macOS 12.3.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - channels(babbaj): `""`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/0y06zg1h1ks4ld6wizg3acraasikgqkk-57y6djpqdmjglkdzgrbsdyjzqkn48ff1-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173216
