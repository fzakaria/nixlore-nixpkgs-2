From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildNimPackage does not respect hardening settings
Date: Sun, 16 Jul 2023 02:19:21 +0000
Message-ID: <243759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243759
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Setting `hardeningEnable = ["pie"];` or `hardeningDisable = ["all"];` in a `nimPackages.buildNimPackage`-based package results in the same output binary (partial RELRO, no PIE, as per `checksec`).

### Steps To Reproduce
`nix build github:eclairevoyant/pacclean` (which includes `hardeningEnable = ["pie"];`)

### Expected behavior
Respect hardening settings

### Screenshots
n/a

### Additional context
The only way currently to pass flags is via `nimFlags`, e.g. for enabling PIE, one must use

```nim
nimFlags = [
  "--passC:'-fPIE'"
  "--passL:'-fPIE -pie'"
];
```

But this is a rather clunky workaround and [is incorrectly documented](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/nim.section.md?plain=1#L76).

### Notify maintainers
@ehmry

### Metadata
n/a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243759
