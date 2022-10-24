From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: INI format doesn't support nested sections
Date: Mon, 24 Oct 2022 18:15:34 +0000
Message-ID: <197598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197598
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
INI format from `pkgs.formats.ini {}` currently doesn't support nested sections, which makes option composition harder and less discoverable. This came up [in Grafana module review](https://github.com/NixOS/nixpkgs/pull/191768#discussion_r1003361077): Nix wanted to treat `services.grafana.settings.auth.anonymous.enabled = true;` as a valid INI syntax and wanted to use `services.grafana.settings."auth.anonymous".enabled = true;` instead.


### Steps To Reproduce
Steps to reproduce the behavior:
1. Write the following option definition:
```nix
with lib;
options.services.grafana.settings = mkOption {
  type = types.submodule {
    freeformType = (pkgs.formats.ini {}).type;
  };
}
```
2. Add the line `services.grafana.settings.auth.anonymous.enabled = true;` line to your config and try to rebuild.
3. Add the line `services.grafana.settings."auth.anonymous".enabled = true;` line to your config and try to rebuild.

### Expected behavior
Both 2 and 3 should build and produce an INI file that has the following entry:
```ini
[auth.anonymous]
enabled = true
```

### Additional context
Nested sections aren't a part of the spec AFAIK, but according to Wikipedia, [some parsers support that feature](https://en.wikipedia.org/wiki/INI_file#Hierarchy_(section_nesting)). It would be great if our parser was one of them, given that other formats work with nested attrsets just fine, and that quirk of INI format isn't easily discoverable.

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.0, NixOS, 22.11 (Raccoon), 22.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/store/r2s8wcc8n4c72p9zg5gsacg8nmdhjvka-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197598
