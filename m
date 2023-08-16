From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: get_iplayer: broken on aarch64-darwin
Date: Wed, 16 Aug 2023 17:34:33 +0000
Message-ID: <249578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249578
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`get_iplayer` produces errors after being called:

```
 get_iplayer --help
/nix/store/3h7nka924q5iy880mjh69a0g4c0lg9l0-perl5.36.0-get_iplayer-3.31/bin/.get_iplayer-wrapped: line 26: package: command not found
/nix/store/3h7nka924q5iy880mjh69a0g4c0lg9l0-perl5.36.0-get_iplayer-3.31/bin/.get_iplayer-wrapped: line 27: my: command not found
/nix/store/3h7nka924q5iy880mjh69a0g4c0lg9l0-perl5.36.0-get_iplayer-3.31/bin/.get_iplayer-wrapped: line 28: my: command not found
/nix/store/3h7nka924q5iy880mjh69a0g4c0lg9l0-perl5.36.0-get_iplayer-3.31/bin/.get_iplayer-wrapped: /nix/store/3h7nka924q5iy880mjh69a0g4c0lg9l0-perl5.36.0-get_iplayer-3.31/bin/get_iplayer: line 29: syntax error near unexpected token `('
/nix/store/3h7nka924q5iy880mjh69a0g4c0lg9l0-perl5.36.0-get_iplayer-3.31/bin/.get_iplayer-wrapped: /nix/store/3h7nka924q5iy880mjh69a0g4c0lg9l0-perl5.36.0-get_iplayer-3.31/bin/get_iplayer: line 29: `$version_text = sprintf("v%.2f", $version) unless $version_text;'
```


### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p get_iplayer`
2. `get_iplayer --help`

### Expected behavior
The command works.

### Notify maintainers

@chewblacka

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.5.0, macOS 13.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249578
