From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.formats.toml changed semantics in 23.05
Date: Tue, 13 Jun 2023 09:06:05 +0000
Message-ID: <237521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237521
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`pkgs.formats.toml` changed behaviour between nixos 22.11 and NixOS 23.05, apparently producing semantically different outputs (which broke our telegraf module)

```
~/nixpkgs nixos-22.11
❯ git rev-parse HEAD
eef86b8a942913a828b9ef13722835f359deef29

~/nixpkgs nixos-22.11
❯ cat $(nix-build --expr '(((import ./. {}).formats.toml {}).generate "test" { processors = { override = [ { tags = { cluster = "staging"; }; } ]; rename = [ { replace = [ { dest = "ceph_telegraf_check"; measurement = "exec"; } ]; }]; }; })')
[processors]
[[processors.override]]
[processors.override.tags]
cluster = "staging"

[[processors.rename]]
[[processors.rename.replace]]
dest = "ceph_telegraf_check"
measurement = "exec"

~/nixpkgs nixos-22.11
❯ git checkout nixos-23.05

~/nixpkgs nixos-23.05
❯ git rev-parse HEAD
d3bb401dcfc5a46ce51cdfb5762e70cc75d082d2

~/nixpkgs nixos-23.05
❯ cat $(nix-build --expr '(((import ./. {}).formats.toml {}).generate "test" { processors = { override = [ { tags = { cluster = "staging"; }; } ]; rename = [ { replace = [ { dest = "ceph_telegraf_check"; measurement = "exec"; } ]; }]; }; })')

[processors]
[processors.override.tags]
cluster = "staging"
[[processors.rename.replace]]
dest = "ceph_telegraf_check"
measurement = "exec"
```

Bisect implies this is the commit that broke(?) remarshal: 620c7eaeeeaed47156d51b04e50ea220614cfa62

Was this intentional?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237521
